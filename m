From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: enable nixos passthru test on linux only
Date: Sun, 16 Aug 2026 19:57:28 +0000
Message-ID: <553419.patch.82964f051891@nixpkgs.nixlore.dev>
In-Reply-To: <553419@nixpkgs.nixlore.dev>
References: <553419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553419/commits/82964f05189135ba4d17a25e9bab3ff7a78b3eb8
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index a6fe8a13efc3..621b5f9e22bc 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -615,6 +615,8 @@ stdenv.mkDerivation (finalAttrs: {
       withInstallCheck = finalAttrs.finalPackage.overrideAttrs (_: {
         doInstallCheck = true;
       });
+    }
+    // lib.optionalAttrs stdenv.hostPlatform.isLinux {
       buildbot-integration = nixosTests.buildbot;
     }
     // lib.optionalAttrs svnSupport {
