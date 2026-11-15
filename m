From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.soco: 0.32.1 -> 0.32.2
Date: Sun, 15 Nov 2026 02:44:55 +0000
Message-ID: <588449.patch.2eb5249e23c5@nixpkgs.nixlore.dev>
In-Reply-To: <588449@nixpkgs.nixlore.dev>
References: <588449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588449/commits/2eb5249e23c51161dedc8077b7f2bf2820f39b1a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/SoCo/SoCo/releases/tag/v0.32.2
---
 pkgs/development/python-modules/soco/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/soco/default.nix b/pkgs/development/python-modules/soco/default.nix
index 7a055b073fe2..9237b8ee7faf 100644
--- a/pkgs/development/python-modules/soco/default.nix
+++ b/pkgs/development/python-modules/soco/default.nix
@@ -18,16 +18,21 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "soco";
-  version = "0.32.1";
+  version = "0.32.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SoCo";
     repo = "SoCo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lGHhhZ7zRM06Fnm7yb5gQSWOQUbsBYW3T1/WfQX2PdA=";
+    hash = "sha256-m7THP4vlQm2x2N+BxyZ0GOFCEzW/SZu4WZrfgNhnHyk=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools >= 84.1.0" "setuptools"
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
