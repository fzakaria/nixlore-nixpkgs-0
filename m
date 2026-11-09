From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ipatool: 2.7.0 -> 2.8.0
Date: Mon, 09 Nov 2026 06:03:44 +0000
Message-ID: <585276.patch.db78c7fbf55f@nixpkgs.nixlore.dev>
In-Reply-To: <585276@nixpkgs.nixlore.dev>
References: <585276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585276/commits/db78c7fbf55f85cfe7e00ffb4a47fa739c592b9f
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/ip/ipatool/package.nix | 26 ++++++++++++--------------
 1 file changed, 12 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ip/ipatool/package.nix b/pkgs/by-name/ip/ipatool/package.nix
index c868168c6d8c..d0d1c0ce13d7 100644
--- a/pkgs/by-name/ip/ipatool/package.nix
+++ b/pkgs/by-name/ip/ipatool/package.nix
@@ -3,28 +3,30 @@
   buildGoModule,
   fetchFromGitHub,
   nix-update-script,
-  testers,
-  ipatool,
   writableTmpDirAsHomeHook,
   installShellFiles,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "ipatool";
-  version = "2.7.0";
+  version = "2.8.0";
 
   src = fetchFromGitHub {
     owner = "majd";
     repo = "ipatool";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-wT2oo2TvwkpH8WC497q7W7hX6PozESpkm240LVGcvLU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-oWcP+CSMq6lnm/Qz1h+1A8Ivp1IpR5MFe42EUjz1eeg=";
   };
 
-  vendorHash = "sha256-ePQ78/Ki1u9US9yLvWVx3oxvBWXYA1Pg3jl+IGYpXW8=";
+  vendorHash = "sha256-Fb5Zufd/K8a0why62V8ShQR65P/FefRFfde5tYVB4JQ=";
 
   # Fixes "import lookup disabled by -mod=vendor" for onepassword-sdk-go on macOS
   proxyVendor = true;
 
+  # Upstream added a developer tool, profilegen, that should not be installed
+  subPackages = [ "." ];
+
   # Fixes "unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/" on macOS
   nativeBuildInputs = [
     writableTmpDirAsHomeHook
@@ -51,14 +53,10 @@ buildGoModule (finalAttrs: {
       --zsh <($out/bin/ipatool completion zsh)
   '';
 
-  passthru = {
-    updateScript = nix-update-script { };
-    tests.version = testers.testVersion {
-      inherit (finalAttrs) version;
-      package = ipatool;
-      command = "ipatool --version";
-    };
-  };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Command-line tool that allows searching and downloading app packages (known as ipa files) from the iOS App Store";
