From: "BrockoliniMorgan" <brockjamesmorgan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webkitgtk_6_0: fix experimental build with vulkan
Date: Thu, 22 Oct 2026 14:02:36 +0000
Message-ID: <577394.patch.83739d1525ff@nixpkgs.nixlore.dev>
In-Reply-To: <577394@nixpkgs.nixlore.dev>
References: <577394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577394/commits/83739d1525fff02a922a70de3017a3c062806895
X-GitHub-Login: BrockoliniMorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vulkan-volk/package.nix   | 2 +-
 pkgs/by-name/we/webkitgtk_6_0/package.nix | 3 +++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vu/vulkan-volk/package.nix b/pkgs/by-name/vu/vulkan-volk/package.nix
index 45757845ccf7..6201f24f3386 100644
--- a/pkgs/by-name/vu/vulkan-volk/package.nix
+++ b/pkgs/by-name/vu/vulkan-volk/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [ cmake ];
-  buildInputs = [ vulkan-headers ];
+  propagatedBuildInputs = [ vulkan-headers ];
 
   cmakeFlags = [ "-DVOLK_INSTALL=1" ];
 
diff --git a/pkgs/by-name/we/webkitgtk_6_0/package.nix b/pkgs/by-name/we/webkitgtk_6_0/package.nix
index 71d9fa3be1d0..379504e84719 100644
--- a/pkgs/by-name/we/webkitgtk_6_0/package.nix
+++ b/pkgs/by-name/we/webkitgtk_6_0/package.nix
@@ -63,6 +63,7 @@
   libbacktrace,
   systemdLibs,
   xdg-dbus-proxy,
+  vulkan-volk,
   replaceVars,
   glib,
   unifdef,
@@ -197,6 +198,8 @@ clangStdenv.mkDerivation (finalAttrs: {
     librice
     # For ENABLE_WEBXR
     openxr-loader
+    # For USE_VULKAN
+    vulkan-volk
   ]
   ++ lib.optionals withLibsecret [
     libsecret
