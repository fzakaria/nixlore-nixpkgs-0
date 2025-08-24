From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.bjoern: add changelog to meta
Date: Sun, 24 Aug 2025 01:02:43 +0000
Message-ID: <436323.patch.3d78b0258b7f@nixpkgs.nixlore.dev>
In-Reply-To: <436323@nixpkgs.nixlore.dev>
References: <436323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436323/commits/3d78b0258b7f836230191ddb6a13607619e72059
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bjoern/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bjoern/default.nix b/pkgs/development/python-modules/bjoern/default.nix
index e7eb25058871..ae4de2f37c9c 100644
--- a/pkgs/development/python-modules/bjoern/default.nix
+++ b/pkgs/development/python-modules/bjoern/default.nix
@@ -11,11 +11,10 @@ buildPythonPackage rec {
   version = "3.2.2";
   format = "setuptools";
 
-  # tests are not published to pypi anymore
   src = fetchFromGitHub {
     owner = "jonashaag";
     repo = "bjoern";
-    rev = version;
+    tag = version;
     hash = "sha256-drFLM6GsgrM8atQDxmb3/1bpj+C1WetQLjNbZqCTzog=";
     fetchSubmodules = true; # fetch http-parser and statsd-c-client submodules
   };
@@ -30,6 +29,7 @@ buildPythonPackage rec {
   meta = with lib; {
     homepage = "https://github.com/jonashaag/bjoern";
     description = "Screamingly fast Python 2/3 WSGI server written in C";
+    changelog = "https://github.com/jonashaag/bjoern/blob/${src.tag}/CHANGELOG";
     license = licenses.bsd2;
     maintainers = with maintainers; [ cmcdragonkai ];
   };
