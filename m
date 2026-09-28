From: "Bad3r" <github@unsigned.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] evil-winrm: automate version bumps with nix-update-script
Date: Mon, 28 Sep 2026 08:49:31 +0000
Message-ID: <567783.patch.a6142140599c@nixpkgs.nixlore.dev>
In-Reply-To: <567783@nixpkgs.nixlore.dev>
References: <567783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567783/commits/a6142140599c049d6f64213653c9179dc65d2d1c
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bundlerUpdateScript only relocks Gemfile.lock and gemset.nix from the in-tree Gemfile, so the fetchFromGitHub tag
never moved and the package stayed on 3.7 through the 3.8, 3.9 and 4.1 releases. Sequencing nix-update-script
ahead of it makes maintainers/scripts/update.nix bump version and hash first, then regenerate the gem set against
the new tag, matching the pattern greenlight already uses.

Validation: nix-shell maintainers/scripts/update.nix --argstr package evil-winrm --arg skip-prompt true, which
performed the 3.7 -> 4.1 bump in this series
---
 pkgs/by-name/ev/evil-winrm/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ev/evil-winrm/package.nix b/pkgs/by-name/ev/evil-winrm/package.nix
index c99f82c7e85c..3fbb0e21f1cf 100644
--- a/pkgs/by-name/ev/evil-winrm/package.nix
+++ b/pkgs/by-name/ev/evil-winrm/package.nix
@@ -6,6 +6,8 @@
   versionCheckHook,
   bundlerEnv,
   bundlerUpdateScript,
+  nix-update-script,
+  _experimental-update-script-combinators,
   writeText,
   krb5,
   sslLegacyProvider ? false,
@@ -64,7 +66,11 @@ stdenv.mkDerivation (finalAttrs: {
       --prefix LD_LIBRARY_PATH : ${krb5.lib}/lib
   '';
 
-  passthru.updateScript = bundlerUpdateScript "evil-winrm";
+  # nix-update runs first so the Bundler regeneration locks the gem set the new release declares.
+  passthru.updateScript = _experimental-update-script-combinators.sequence [
+    (nix-update-script { })
+    (bundlerUpdateScript "evil-winrm")
+  ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
