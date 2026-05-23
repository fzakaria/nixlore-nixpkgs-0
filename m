From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mysql-shell_9: fix build with libc++ 21
Date: Sat, 23 May 2026 09:01:02 +0000
Message-ID: <523285.patch.8f85bca57f03@nixpkgs.nixlore.dev>
In-Reply-To: <523285@nixpkgs.nixlore.dev>
References: <523285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523285/commits/8f85bca57f03cecd3a62db383e89fc17e0d23b0d
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/mysql-shell/9.nix      |  4 ++++
 .../mysql-shell/mysql-server-libcxx-21.patch  | 22 +++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/tools/mysql-shell/mysql-server-libcxx-21.patch

diff --git a/pkgs/development/tools/mysql-shell/9.nix b/pkgs/development/tools/mysql-shell/9.nix
index e530484240e1..54ec76ca3c3b 100644
--- a/pkgs/development/tools/mysql-shell/9.nix
+++ b/pkgs/development/tools/mysql-shell/9.nix
@@ -73,6 +73,10 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace ../mysql/cmake/os/Darwin.cmake --replace-fail /usr/bin/libtool libtool
 
     substituteInPlace cmake/libutils.cmake --replace-fail /usr/bin/libtool libtool
+
+    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+      patch -d .. -p1 < ${./mysql-server-libcxx-21.patch}
+    ''}
   '';
 
   strictDeps = true;
diff --git a/pkgs/development/tools/mysql-shell/mysql-server-libcxx-21.patch b/pkgs/development/tools/mysql-shell/mysql-server-libcxx-21.patch
new file mode 100644
index 000000000000..ffdd259582e6
--- /dev/null
+++ b/pkgs/development/tools/mysql-shell/mysql-server-libcxx-21.patch
@@ -0,0 +1,22 @@
+diff --git a/mysql/libs/mysql/gtid/tag_plain.h b/mysql/libs/mysql/gtid/tag_plain.h
+index 4703a5b0d6e..914c6a4b777 100644
+--- a/mysql/libs/mysql/gtid/tag_plain.h
++++ b/mysql/libs/mysql/gtid/tag_plain.h
+@@ -28,6 +28,7 @@
+ #include <cstring>
+ #include <memory>
+ #include <string>
++#include <type_traits>
+ 
+ #include "mysql/gtid/gtid_constants.h"  // tag_max_length
+ 
+@@ -80,7 +81,8 @@ struct Tag_plain {
+   unsigned char m_data[tag_max_length + 1];
+ };
+ 
+-static_assert(std::is_trivial_v<Tag_plain>);
++static_assert(std::is_trivially_copyable_v<Tag_plain>);
++static_assert(std::is_trivially_default_constructible_v<Tag_plain>);
+ static_assert(std::is_standard_layout_v<Tag_plain>);
+ 
+ }  // namespace mysql::gtid
