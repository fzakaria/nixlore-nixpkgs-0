From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-relevant-history: switch to pyproject
Date: Fri, 22 May 2026 03:12:54 +0000
Message-ID: <522899.patch.e5317c9ede85@nixpkgs.nixlore.dev>
In-Reply-To: <522899@nixpkgs.nixlore.dev>
References: <522899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522899/commits/e5317c9ede85d443f390926a81c637c95d387931
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-relevant-history/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-relevant-history/package.nix b/pkgs/by-name/gi/git-relevant-history/package.nix
index fdf6d189b3bc..1e89e2796883 100644
--- a/pkgs/by-name/gi/git-relevant-history/package.nix
+++ b/pkgs/by-name/gi/git-relevant-history/package.nix
@@ -10,14 +10,18 @@
 python3.pkgs.buildPythonApplication {
   pname = "git-relevant-history";
   version = "1.0.0-unstable-2022-09-15";
-  format = "setuptools";
+  pyproject = true;
+
   src = fetchFromGitHub {
     owner = "rainlabs-eu";
     repo = "git-relevant-history";
     rev = "84552324d7cb4790db86282fc61bf98a05b7a4fd";
     hash = "sha256-46a6TR1Hi3Lg2DTmOp1aV5Uhd4IukTojZkA3TVbTnRY=";
   };
-  propagatedBuildInputs = [
+
+  build-system = [ python3.pkgs.setuptools ];
+
+  dependencies = [
     git
     git-filter-repo
     python3.pkgs.docopt
