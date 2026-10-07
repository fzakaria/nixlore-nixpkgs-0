From: "Jon Bergerandi" <jonbergerandi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goimapnotify: set version at build time
Date: Wed, 07 Oct 2026 10:33:23 +0000
Message-ID: <571267.patch.b2f50304a9ed@nixpkgs.nixlore.dev>
In-Reply-To: <571267@nixpkgs.nixlore.dev>
References: <571267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571267/commits/b2f50304a9edfb6873c23c9361c8ea0ad362aaf5
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`goimapnotify -version` printed an empty line because the gittag
variable was never set. Pass it through ldflags and add versionCheckHook
so it stays that way.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/go/goimapnotify/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/go/goimapnotify/package.nix b/pkgs/by-name/go/goimapnotify/package.nix
index fca8347707e5..3553227516ea 100644
--- a/pkgs/by-name/go/goimapnotify/package.nix
+++ b/pkgs/by-name/go/goimapnotify/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitLab,
   lib,
   runtimeShell,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -24,6 +25,12 @@ buildGoModule (finalAttrs: {
     done
   '';
 
+  ldflags = [ "-X main.gittag=${finalAttrs.version}" ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-version";
+
   meta = {
     description = "Execute scripts on IMAP mailbox changes (new/deleted/updated messages) using IDLE";
     homepage = "https://gitlab.com/shackra/goimapnotify";
