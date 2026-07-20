From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.grpcio-gcp: migrate to pyproject
Date: Mon, 20 Jul 2026 13:38:57 +0000
Message-ID: <543856.patch.b92cea929aec@nixpkgs.nixlore.dev>
In-Reply-To: <543856@nixpkgs.nixlore.dev>
References: <543856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543856/commits/b92cea929aec7c1e94f29b8e686ce1730b1cda32
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/grpcio-gcp/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/grpcio-gcp/default.nix b/pkgs/development/python-modules/grpcio-gcp/default.nix
index 3e42ab42f171..e9c222b3b283 100644
--- a/pkgs/development/python-modules/grpcio-gcp/default.nix
+++ b/pkgs/development/python-modules/grpcio-gcp/default.nix
@@ -2,20 +2,23 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   grpcio,
 }:
 
 buildPythonPackage rec {
   pname = "grpcio-gcp";
   version = "0.2.2";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "e292605effc7da39b7a8734c719afb12ec4b5362add3528d8afad3aa3aa9057c";
   };
 
-  propagatedBuildInputs = [ grpcio ];
+  build-system = [ setuptools ];
+
+  dependencies = [ grpcio ];
 
   meta = {
     description = "gRPC extensions for Google Cloud Platform";
