From: "langsjo" <104687438+langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-copilot-cli: add interactive bash to path
Date: Sat, 11 Apr 2026 23:53:25 +0000
Message-ID: <509133.patch.e9f1eb1c0955@nixpkgs.nixlore.dev>
In-Reply-To: <509133@nixpkgs.nixlore.dev>
References: <509133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509133/commits/e9f1eb1c09559b5262070d6506bb2ca638c13fca
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/github-copilot-cli/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/github-copilot-cli/package.nix b/pkgs/by-name/gi/github-copilot-cli/package.nix
index 26065a74bf37..f408caddd037 100644
--- a/pkgs/by-name/gi/github-copilot-cli/package.nix
+++ b/pkgs/by-name/gi/github-copilot-cli/package.nix
@@ -4,6 +4,7 @@
   autoPatchelfHook,
   fetchurl,
   makeBinaryWrapper,
+  bash,
   versionCheckHook,
 }:
 
@@ -40,7 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     # Filename must explictly be "copilot" for internal self-referencing
     makeWrapper $out/libexec/copilot $out/bin/copilot \
-      --add-flags "--no-auto-update"
+      --add-flags "--no-auto-update" \
+      --prefix PATH : "${lib.makeBinPath [ bash ]}"
   '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
