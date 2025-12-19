From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/27] cargo-deadlinks: prepare for structuredAttrs
Date: Fri, 19 Dec 2025 15:54:38 +0000
Message-ID: <472429.patch.ad32373cb260@nixpkgs.nixlore.dev>
In-Reply-To: <472429@nixpkgs.nixlore.dev>
References: <472429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472429/commits/ad32373cb260d7890db17a1cf1054d41ca7c82cc
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-deadlinks/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-deadlinks/package.nix b/pkgs/by-name/ca/cargo-deadlinks/package.nix
index 3e55dea4f82e..6ffb9137fab9 100644
--- a/pkgs/by-name/ca/cargo-deadlinks/package.nix
+++ b/pkgs/by-name/ca/cargo-deadlinks/package.nix
@@ -20,15 +20,16 @@ rustPlatform.buildRustPackage rec {
 
   checkFlags = [
     # uses internet
-    "--skip non_existent_http_link --skip working_http_check"
+    "--skip=non_existent_http_link"
+    "--skip=working_http_check"
     # makes assumption about HTML paths that changed in rust 1.82.0
-    "--skip simple_project::it_checks_okay_project_correctly"
-    "--skip cli_args::it_passes_arguments_through_to_cargo"
+    "--skip=simple_project::it_checks_okay_project_correctly"
+    "--skip=cli_args::it_passes_arguments_through_to_cargo"
   ]
-  ++
-    lib.optional (stdenv.hostPlatform.system != "x86_64-linux")
-      # assumes the target is x86_64-unknown-linux-gnu
-      "--skip simple_project::it_checks_okay_project_correctly";
+  ++ lib.optionals (stdenv.hostPlatform.system != "x86_64-linux") [
+    # assumes the target is x86_64-unknown-linux-gnu
+    "--skip=simple_project::it_checks_okay_project_correctly"
+  ];
 
   meta = {
     description = "Cargo subcommand to check rust documentation for broken links";
