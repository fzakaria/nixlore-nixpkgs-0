From: "Giorgio Gallo" <giorgio.gallo@bitnic.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] watchexec: 2.5.1 -> 2.8.0
Date: Sat, 28 Nov 2026 21:29:40 +0000
Message-ID: <594731.patch.4bfae2fdc826@nixpkgs.nixlore.dev>
In-Reply-To: <594731@nixpkgs.nixlore.dev>
References: <594731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594731/commits/4bfae2fdc82672bc5a97a44647f198ad7a411d67
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/watchexec/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wa/watchexec/package.nix b/pkgs/by-name/wa/watchexec/package.nix
index 0bf91b22f52a..9d42edafc153 100644
--- a/pkgs/by-name/wa/watchexec/package.nix
+++ b/pkgs/by-name/wa/watchexec/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "watchexec";
-  version = "2.5.1";
+  version = "2.8.0";
 
   src = fetchFromGitHub {
     owner = "watchexec";
     repo = "watchexec";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Dobb+l24nL01od+KET3PGgDzFaYr1LPhkPrbpA3G6y4=";
+    hash = "sha256-IyzJpf7VEUKy9qGgwaDRQJr2E8J1hw1RifuW9/UUCWM=";
   };
 
-  cargoHash = "sha256-ZwF5nNI2ESwgaH129MhcJPlhtmxqwhhQ9W49u9bilRk=";
+  cargoHash = "sha256-m3lDL9HfXpIYZLrjtrSa8FWgVT3eXDAkBkMknHqwR4I=";
 
   nativeBuildInputs = [ installShellFiles ];
 
@@ -30,8 +30,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   checkFlags = [
-    "--skip=help"
-    "--skip=help_short"
+    # v2.8.0: these fail in the build sandbox, but seem to work fine outside it
+    "--skip=args::filtering::tests::relative_watched_paths_resolve_against_the_workdir"
+    "--skip=dirs::tests::discovers_the_origin_of_a_watched_path"
+    "--skip=dirs::tests::discovers_the_same_origin_from_anywhere_in_the_project"
   ];
 
   postPatch = ''
