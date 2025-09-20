From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-relevant-history: standardize version format; add updateScript
Date: Sat, 20 Sep 2025 19:47:20 +0000
Message-ID: <444752.patch.9a98cc696b7b@nixpkgs.nixlore.dev>
In-Reply-To: <444752@nixpkgs.nixlore.dev>
References: <444752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444752/commits/9a98cc696b7b840fe6022bb15352a72f64319b1c
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-relevant-history/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-relevant-history/package.nix b/pkgs/by-name/gi/git-relevant-history/package.nix
index 19e2fd92b140..cdce229299f2 100644
--- a/pkgs/by-name/gi/git-relevant-history/package.nix
+++ b/pkgs/by-name/gi/git-relevant-history/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  unstableGitUpdater,
   python3,
   git,
   git-filter-repo,
@@ -8,7 +9,7 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "git-relevant-history";
-  version = "2022-09-15";
+  version = "1.0.0-unstable-2022-09-15";
   format = "setuptools";
   src = fetchFromGitHub {
     owner = "rainlabs-eu";
@@ -22,6 +23,8 @@ python3.pkgs.buildPythonApplication {
     python3.pkgs.docopt
   ];
 
+  passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
+
   meta = with lib; {
     description = "Extract only relevant history from git repo";
     homepage = "https://github.com/rainlabs-eu/git-relevant-history";
