From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sqlcipher3: fix build by removing conan build dependency
Date: Tue, 24 Feb 2026 13:13:43 +0000
Message-ID: <493659.patch.98e9d6b707db@nixpkgs.nixlore.dev>
In-Reply-To: <493659@nixpkgs.nixlore.dev>
References: <493659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493659/commits/98e9d6b707db6f1504b456bcf4b31ea2a24fb023
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream added conan to pyproject.toml's build-system requires. Conan
is used to fetch OpenSSL at build time for CI wheel builds, but is
unnecessary in nixpkgs since OpenSSL is provided via buildInputs. The
setup.py already handles missing conan gracefully.
---
 pkgs/development/python-modules/sqlcipher3/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/sqlcipher3/default.nix b/pkgs/development/python-modules/sqlcipher3/default.nix
index 397b01d0e767..b4e4bfcd6787 100644
--- a/pkgs/development/python-modules/sqlcipher3/default.nix
+++ b/pkgs/development/python-modules/sqlcipher3/default.nix
@@ -19,6 +19,14 @@ buildPythonPackage {
     hash = "sha256-orZ1KJuoiJ84liWiHzoB8f8VmlUbW4j7qP2S2g4COAo=";
   };
 
+  postPatch = ''
+    # Remove conan from build dependencies; it is used upstream to fetch
+    # OpenSSL at build time, but we provide it via buildInputs instead.
+    # setup.py already handles the missing conan case gracefully.
+    substituteInPlace pyproject.toml \
+      --replace-fail '"conan>=2.0",' ""
+  '';
+
   build-system = [
     setuptools
   ];
