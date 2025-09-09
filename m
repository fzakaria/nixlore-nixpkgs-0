From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] audit: disable static by default
Date: Tue, 09 Sep 2025 16:45:28 +0000
Message-ID: <441506.patch.7596747f62b4@nixpkgs.nixlore.dev>
In-Reply-To: <441506@nixpkgs.nixlore.dev>
References: <441506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441506/commits/7596747f62b44b2b4a651d8e8c4896dd0a198715
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audit/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/au/audit/package.nix b/pkgs/by-name/au/audit/package.nix
index 6fb35c7340ac..8a542b78cc8b 100644
--- a/pkgs/by-name/au/audit/package.nix
+++ b/pkgs/by-name/au/audit/package.nix
@@ -41,10 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs auparse/test/auparse_test.py
   '';
 
-  # https://github.com/linux-audit/audit-userspace/issues/474
-  # building databuf_test fails otherwise, as that uses hidden symbols only available in the static builds
-  dontDisableStatic = true;
-
   outputs = [
     "bin"
     "lib"
