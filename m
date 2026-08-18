From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/23] python3Packages.nats-python: migrate to finalAttrs
Date: Tue, 18 Aug 2026 15:18:15 +0000
Message-ID: <553966.patch.6f6798357596@nixpkgs.nixlore.dev>
In-Reply-To: <553966@nixpkgs.nixlore.dev>
References: <553966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553966/commits/6f6798357596097c9026fbd7802b75b26b6879fe
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nats-python/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/nats-python/default.nix b/pkgs/development/python-modules/nats-python/default.nix
index 0c1745aa4b39..9e2ed2b6281f 100644
--- a/pkgs/development/python-modules/nats-python/default.nix
+++ b/pkgs/development/python-modules/nats-python/default.nix
@@ -8,7 +8,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "nats-python";
   version = "0.8.0";
   pyproject = true;
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "Gr1N";
     repo = "nats-python";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-7/AGQfPEuSeoRGUXeyDZNbLhapfQa7vhrSPHRruf+sg=";
   };
 
@@ -44,8 +44,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python client for NATS messaging system";
     homepage = "https://github.com/Gr1N/nats-python";
-    changelog = "https://github.com/Gr1N/nats-python/releases/tag/${version}";
+    changelog = "https://github.com/Gr1N/nats-python/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
