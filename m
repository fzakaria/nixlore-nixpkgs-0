From: "LuoChen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linyaps: bind whole /nix/store instead of per-path mounts
Date: Sat, 12 Sep 2026 03:07:54 +0000
Message-ID: <562460.patch.8a7dfa261e45@nixpkgs.nixlore.dev>
In-Reply-To: <562460@nixpkgs.nixlore.dev>
References: <562460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562460/commits/8a7dfa261e4575deb9427629a9f50882c5886f95
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linyaps/fix-host-path.patch | 70 ++++++---------------
 1 file changed, 19 insertions(+), 51 deletions(-)

diff --git a/pkgs/by-name/li/linyaps/fix-host-path.patch b/pkgs/by-name/li/linyaps/fix-host-path.patch
index dd3c460362ec..e8da52d37cb0 100644
--- a/pkgs/by-name/li/linyaps/fix-host-path.patch
+++ b/pkgs/by-name/li/linyaps/fix-host-path.patch
@@ -1,17 +1,16 @@
 diff --git a/libs/oci-cfg-generators/src/linglong/oci-cfg-generators/container_cfg_builder.cpp b/libs/oci-cfg-generators/src/linglong/oci-cfg-generators/container_cfg_builder.cpp
-index 787e70cb..a71df46a 100644
+index 72d5890..ac63c57 100644
 --- a/libs/oci-cfg-generators/src/linglong/oci-cfg-generators/container_cfg_builder.cpp
 +++ b/libs/oci-cfg-generators/src/linglong/oci-cfg-generators/container_cfg_builder.cpp
-@@ -19,6 +19,8 @@
+@@ -30,6 +30,7 @@
  #include <iomanip>
  #include <iostream>
- #include <vector>
+ #include <sstream>
 +#include <unordered_map>
-+#include <unordered_set>
+ #include <vector>
  
- #include <sys/stat.h>
- #include <sys/types.h>
-@@ -432,19 +434,67 @@ ContainerCfgBuilder &ContainerCfgBuilder::bindHostRoot() noexcept
+ #include <grp.h>
+@@ -596,19 +597,36 @@ ContainerCfgBuilder &ContainerCfgBuilder::bindHostRoot() noexcept
  
  ContainerCfgBuilder &ContainerCfgBuilder::bindHostStatics() noexcept
  {
@@ -27,16 +26,27 @@ index 787e70cb..a71df46a 100644
 +        { "/etc/machine-id", "" },
 +        { "/var/cache/fontconfig", "" },
 +
-+        { "/run/current-system/sw/lib/locale", "/usr/lib/locale"},
++        { "/run/current-system/sw/lib/locale", "/usr/lib/locale" },
 +        { "/run/current-system/sw/share/X11/fonts", "/usr/share/fonts" },
 +        { "/run/current-system/sw/share/icons", "/usr/share/icons" },
 +        { "/run/current-system/sw/share/themes", "/usr/share/themes" },
++
++        // Bind the whole host store read-only instead of chasing symlinks under
++        // /run/current-system/sw/share/{X11/fonts,icons,themes} and mounting each
++        // resolved /nix/store/<hash> entry at the same volatile path inside the
++        // sandbox: whenever a system update changes any store path, ll-box would
++        // have to create the new mount point below the cached (persistent,
++        // deepin-linglong-owned) overlay layer, which fails with EACCES and
++        // leaves the container permanently unstartable. A single stable
++        // destination decouples the mount set from the host generation. This is
++        // not a sandbox boundary change: the sandbox already exposes the whole
++        // host rootfs at /run/host/rootfs.
++        { "/nix/store", "" },
      };
  
      hostStaticsMount = std::vector<Mount>{};
 -    for (const auto &loc : statics) {
 -        bindIfExist(*hostStaticsMount, loc);
-+    auto nixStorePaths = std::unordered_set<std::string>{};
 +    for (const auto &[source, destination] : statics) {
 +        if (!std::filesystem::exists(source)) {
 +            std::cerr << "[bindHostStatics] Skipping non-existent path: " << source << std::endl;
@@ -44,48 +54,6 @@ index 787e70cb..a71df46a 100644
 +        }
 +
 +        bindIfExist(*hostStaticsMount, source, destination);
-+
-+        std::string sourcePathPrefix = "/run/current-system/sw/share/";
-+        std::string nixStorePrefix = "/nix/store/";
-+
-+        if (source.string().rfind(sourcePathPrefix, 0) != 0)
-+            continue;
-+
-+        std::error_code ec;
-+        for (const std::filesystem::directory_entry &dir_entry :
-+             std::filesystem::recursive_directory_iterator(source, std::filesystem::directory_options::skip_permission_denied, ec)) 
-+        {
-+            if (ec) {
-+                std::cerr << "[bindHostStatics] Failed to iterate directory: " << source << ", error: " << ec.message() << std::endl;
-+                break;
-+            }
-+
-+            if (!dir_entry.is_symlink(ec) || ec) {
-+                if (ec)
-+                    std::cerr << "[bindHostStatics] Failed to check symlink: " << dir_entry.path() << ", error: " << ec.message() << std::endl;
-+                continue;
-+            }
-+
-+            std::filesystem::path targetPath = std::filesystem::canonical(dir_entry.path(), ec);
-+            if (ec) {
-+                std::cerr << "[bindHostStatics] Failed to resolve symlink: " << dir_entry.path() << ", error: " << ec.message() << std::endl;
-+                continue;
-+            }
-+
-+            std::string target = targetPath.string();
-+            if (target.rfind(nixStorePrefix, 0) != 0)
-+                continue;
-+
-+            auto endPos = target.find('/', nixStorePrefix.length());
-+            if (endPos != std::string::npos)
-+                nixStorePaths.insert(target.substr(0, endPos));
-+            else
-+                nixStorePaths.insert(target);
-+        }
-+    }
-+
-+    for (const std::string &path : nixStorePaths) {
-+        bindIfExist(*hostStaticsMount, path);
      }
  
      return *this;
