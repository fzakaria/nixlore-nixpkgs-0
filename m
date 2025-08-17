From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] textlint: enable versionCheckHook
Date: Sun, 17 Aug 2025 14:43:08 +0000
Message-ID: <434490.patch.efed2319937b@nixpkgs.nixlore.dev>
In-Reply-To: <434490@nixpkgs.nixlore.dev>
References: <434490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434490/commits/efed2319937bfec0b9a7313b704f15c3f2d02689
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/textlint/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/te/textlint/package.nix b/pkgs/by-name/te/textlint/package.nix
index 7f9d30bf8c64..cd6144c078c5 100644
--- a/pkgs/by-name/te/textlint/package.nix
+++ b/pkgs/by-name/te/textlint/package.nix
@@ -5,6 +5,7 @@
   makeWrapper,
   nodejs-slim,
   pnpm_9,
+  versionCheckHook,
   runCommand,
   textlint,
   textlint-plugin-latex2e,
@@ -97,6 +98,10 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
   passthru = {
     withPackages =
       ps:
