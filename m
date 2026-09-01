From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conftest: 0.63.0 -> 0.69.0
Date: Tue, 01 Sep 2026 06:23:39 +0000
Message-ID: <558693.patch.36d2d0255025@nixpkgs.nixlore.dev>
In-Reply-To: <558693@nixpkgs.nixlore.dev>
References: <558693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558693/commits/36d2d025502551e16add0712f4d429158d9e7dea
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated `ldflags` -X to point where `Version` variable is at
Added env `XDG_DATA_HOME` for `versionCheckHook` as upstream's
dependency `tzrikka/xdg` uses it
---
 pkgs/by-name/co/conftest/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/conftest/package.nix b/pkgs/by-name/co/conftest/package.nix
index a20bd9201fda..8e9178d2f59c 100644
--- a/pkgs/by-name/co/conftest/package.nix
+++ b/pkgs/by-name/co/conftest/package.nix
@@ -11,7 +11,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "conftest";
-  version = "0.63.0";
+  version = "0.69.0";
 
   __darwinAllowLocalNetworking = true; # required for tests
 
@@ -19,14 +19,14 @@ buildGoModule (finalAttrs: {
     owner = "open-policy-agent";
     repo = "conftest";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gmfzMup4fdsbdyUufxjcJRPF2faj3RUlvIn2ciyalaQ=";
+    hash = "sha256-kF4kako/88FxV10RZ9zNM7eq/Qlz41tEtnUnTB12KtM=";
   };
-  vendorHash = "sha256-pBUWM6st5FhhOki3n9NIN4/U8JB7Kq3Aph3AtQs+Ogg=";
+  vendorHash = "sha256-vcIY3AZkl/U0l2eyWHZGHrjQyW5TWt9oPDb4BXcNUtY=";
 
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/open-policy-agent/conftest/internal/commands.version=${finalAttrs.version}"
+    "-X github.com/open-policy-agent/conftest/internal/version.Version=${finalAttrs.version}"
   ];
 
   nativeBuildInputs = [
@@ -57,6 +57,11 @@ buildGoModule (finalAttrs: {
     versionCheckHook
   ];
 
+  versionCheckKeepEnvironment = [ "XDG_DATA_HOME" ];
+  preVersionCheck = ''
+    export XDG_DATA_HOME="$(mktemp -d)"
+  '';
+
   meta = {
     description = "Write tests against structured configuration data";
     mainProgram = "conftest";
