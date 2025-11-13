From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] obfs4: add versionCheckHook
Date: Thu, 13 Nov 2025 16:05:37 +0000
Message-ID: <461290.patch.8fdf7ab268b1@nixpkgs.nixlore.dev>
In-Reply-To: <461290@nixpkgs.nixlore.dev>
References: <461290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461290/commits/8fdf7ab268b12a81d9bb092b2ee846575532d254
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obfs4/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ob/obfs4/package.nix b/pkgs/by-name/ob/obfs4/package.nix
index eb40aeff4809..ddf287173eb2 100644
--- a/pkgs/by-name/ob/obfs4/package.nix
+++ b/pkgs/by-name/ob/obfs4/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitLab,
   installShellFiles,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -25,6 +26,7 @@ buildGoModule (finalAttrs: {
   ldflags = [
     "-s"
     "-w"
+    "-X main.lyrebirdVersion=${finalAttrs.version}"
   ];
 
   subPackages = [ "cmd/lyrebird" ];
@@ -36,6 +38,10 @@ buildGoModule (finalAttrs: {
     ln -s $out/share/man/man1/{lyrebird,obfs4proxy}.1
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
   meta = {
     description = "Circumvents censorship by transforming Tor traffic between clients and bridges";
     longDescription = ''
