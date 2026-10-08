From: "Stefan Lendl" <git@stfl.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] iwd: add nixosTests.iwd to passthru.tests
Date: Thu, 08 Oct 2026 23:23:56 +0000
Message-ID: <571920.patch.0cafcb711d38@nixpkgs.nixlore.dev>
In-Reply-To: <571920@nixpkgs.nixlore.dev>
References: <571920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571920/commits/0cafcb711d38ce08c3569dd3b6715a642dd28539
X-GitHub-Login: stfl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/iw/iwd/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/iw/iwd/package.nix b/pkgs/by-name/iw/iwd/package.nix
index ff333d35e370..777022be062d 100644
--- a/pkgs/by-name/iw/iwd/package.nix
+++ b/pkgs/by-name/iw/iwd/package.nix
@@ -12,6 +12,7 @@
   openssl,
   python3Packages,
   gitUpdater,
+  nixosTests,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -126,6 +127,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  passthru.tests = { inherit (nixosTests) iwd; };
+
   passthru.updateScript = gitUpdater {
     # No nicer place to find latest release.
     url = "https://git.kernel.org/pub/scm/network/wireless/iwd.git";
