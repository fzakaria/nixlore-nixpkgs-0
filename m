From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] scraper: modernize
Date: Tue, 16 Dec 2025 11:06:52 +0000
Message-ID: <471323.patch.05c578996061@nixpkgs.nixlore.dev>
In-Reply-To: <471323@nixpkgs.nixlore.dev>
References: <471323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471323/commits/05c578996061b75e38a0f831dabc935317cd8080
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Update GitHub repository owner
  1. Web Archive snapshot showing the old URL:
    https://web.archive.org/web/20240625100229/https://github.com/causal-agent/scraper
  2. Web Archive snapshot confirming the transfer:
    https://web.archive.org/web/20240910110851/https://github.com/causal-agent/scraper
  3. Clarification commit in v0.25.0:
    https://github.com/rust-scraper/scraper/commit/29b3d8f9f551ec2181a23a8d7dadd884516b1374

* Prefer `fetchFromGitHub`
  `Cargo.lock` is available in the repository

* Add `updateScript`

* Prefer `finalAttrs`
---
 pkgs/by-name/sc/scraper/package.nix | 25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sc/scraper/package.nix b/pkgs/by-name/sc/scraper/package.nix
index 23704a7d251f..52e84efd7715 100644
--- a/pkgs/by-name/sc/scraper/package.nix
+++ b/pkgs/by-name/sc/scraper/package.nix
@@ -1,17 +1,20 @@
 {
   lib,
   rustPlatform,
-  fetchCrate,
+  fetchFromGitHub,
   installShellFiles,
+  nix-update-script,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "scraper";
   version = "0.24.0";
 
-  src = fetchCrate {
-    inherit pname version;
-    hash = "sha256-/WdzwqwxTZiWyLV/W0nsMgVJ+o3wJU6u0gOMZva+WSM=";
+  src = fetchFromGitHub {
+    owner = "rust-scraper";
+    repo = "scraper";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-T4a5eRWapDPctF8Nc2kIlgJGTckqlvt2ujARsNZH06k=";
   };
 
   cargoHash = "sha256-0k8tYJbsWRAWn7stsodC8qkzzl3O8AZ1QrQ7i/n2YzY=";
@@ -19,15 +22,19 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [ installShellFiles ];
 
   postInstall = ''
-    installManPage scraper.1
+    installManPage scraper/scraper.1
   '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Tool to query HTML files with CSS selectors";
     mainProgram = "scraper";
-    homepage = "https://github.com/causal-agent/scraper";
-    changelog = "https://github.com/causal-agent/scraper/releases/tag/v${version}";
+    homepage = "https://github.com/rust-scraper/scraper";
+    changelog = "https://github.com/rust-scraper/scraper/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.isc;
     maintainers = [ ];
   };
-}
+})
