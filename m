From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] cygwin.w32api-headers: init as mingw_w64_headers derivative
Date: Tue, 30 Sep 2025 21:30:52 +0000
Message-ID: <447586.patch.6eb63c48d255@nixpkgs.nixlore.dev>
In-Reply-To: <447586@nixpkgs.nixlore.dev>
References: <447586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447586/commits/6eb63c48d255839f65e5801294d18f89a54ac2a9
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Brian McKenna <brian@brianmckenna.org>
---
 pkgs/os-specific/cygwin/default.nix        |  1 +
 pkgs/os-specific/cygwin/w32api/default.nix | 35 ++++++++++++++++++++++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/os-specific/cygwin/w32api/default.nix

diff --git a/pkgs/os-specific/cygwin/default.nix b/pkgs/os-specific/cygwin/default.nix
index d4832aaa360d..9e33e0aedc4b 100644
--- a/pkgs/os-specific/cygwin/default.nix
+++ b/pkgs/os-specific/cygwin/default.nix
@@ -14,5 +14,6 @@ makeScopeWithSplicing' {
       callPackage = self.callPackage;
     in
     {
+      w32api-headers = callPackage ./w32api { };
     };
 }
diff --git a/pkgs/os-specific/cygwin/w32api/default.nix b/pkgs/os-specific/cygwin/w32api/default.nix
new file mode 100644
index 000000000000..792dbe8a1e33
--- /dev/null
+++ b/pkgs/os-specific/cygwin/w32api/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenvNoCC,
+  windows,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "w32api-headers";
+
+  inherit (windows.mingw_w64_headers)
+    version
+    src
+    ;
+
+  configureFlags = [ (lib.enableFeature true "w32api") ];
+
+  preConfigure = ''
+    cd mingw-w64-headers
+  '';
+
+  passthru = {
+    incdir = "/include/w32api/";
+    libdir = "/lib/w32api/";
+  };
+
+  meta = {
+    description = "MinGW w32api package for Cygwin";
+    inherit (windows.mingw_w64_headers.meta)
+      homepage
+      downloadPage
+      license
+      ;
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+    teams = [ lib.maintainers.corngood ];
+  };
+})
