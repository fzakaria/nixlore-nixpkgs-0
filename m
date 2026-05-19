From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pi-coding-agent: include `fd` in closure
Date: Tue, 19 May 2026 04:45:59 +0000
Message-ID: <521816.patch.bd2b7067a4ad@nixpkgs.nixlore.dev>
In-Reply-To: <521816@nixpkgs.nixlore.dev>
References: <521816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521816/commits/bd2b7067a4ad2e2566aadeb9d5cc638ceb24b670
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pi-coding-agent/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pi-coding-agent/package.nix b/pkgs/by-name/pi/pi-coding-agent/package.nix
index a979e9e1ff07..c24e3e1ad58c 100644
--- a/pkgs/by-name/pi/pi-coding-agent/package.nix
+++ b/pkgs/by-name/pi/pi-coding-agent/package.nix
@@ -6,6 +6,7 @@
   versionCheckHook,
   writableTmpDirAsHomeHook,
   ripgrep,
+  fd,
   makeBinaryWrapper,
   stdenvNoCC,
 }:
@@ -77,7 +78,12 @@ buildNpmPackage (finalAttrs: {
       "$nm/@anthropic-ai/sandbox-runtime/vendor/seccomp"
   '';
 
-  postFixup = "wrapProgram $out/bin/pi --prefix PATH : ${lib.makeBinPath [ ripgrep ]}";
+  postFixup = "wrapProgram $out/bin/pi --prefix PATH : ${
+    lib.makeBinPath [
+      ripgrep
+      fd
+    ]
+  }";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [
