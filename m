From: "Kevin Menard" <kevin@nirvdrum.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] worktrunk: drop skip for a test removed upstream
Date: Wed, 14 Oct 2026 18:50:17 +0000
Message-ID: <574096.patch.91cdd7580b0a@nixpkgs.nixlore.dev>
In-Reply-To: <574096@nixpkgs.nixlore.dev>
References: <574096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574096/commits/91cdd7580b0a762be8cb411557f7f2de152ebd56
X-GitHub-Login: nirvdrum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/worktrunk/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/wo/worktrunk/package.nix b/pkgs/by-name/wo/worktrunk/package.nix
index eef11a04c4b2..53088f243d86 100644
--- a/pkgs/by-name/wo/worktrunk/package.nix
+++ b/pkgs/by-name/wo/worktrunk/package.nix
@@ -54,8 +54,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeCheckInputs = [ gitMinimal ];
 
   checkFlags = [
-    # Expects `which` on PATH
-    "--skip=output::commit_generation::tests::test_command_exists_known_command"
     # Integration tests use insta snapshots with environment-specific paths
     "--skip=integration_tests::"
     # Relies on environment-specific behavior. Notably, fails on the r-ryantm update-bot host
