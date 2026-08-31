From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mkdocs-embed-file-plugin: fix build
Date: Mon, 31 Aug 2026 12:04:23 +0000
Message-ID: <558365.patch.461fa9704ade@nixpkgs.nixlore.dev>
In-Reply-To: <558365@nixpkgs.nixlore.dev>
References: <558365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558365/commits/461fa9704ade762e386d94055ee2880fc65c3c5e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mkdocs-embed-file-plugin/default.nix      | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/mkdocs-embed-file-plugin/default.nix b/pkgs/development/python-modules/mkdocs-embed-file-plugin/default.nix
index 7384e05e23b2..4d7ce6705f38 100644
--- a/pkgs/development/python-modules/mkdocs-embed-file-plugin/default.nix
+++ b/pkgs/development/python-modules/mkdocs-embed-file-plugin/default.nix
@@ -27,6 +27,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-6FmMMaR+gyp5Gx0oXiDYvsr6uA8hwrV93YYrYkJsMNY=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "version = \"2.1.4\"" "version = \"${finalAttrs.version}\""
+  '';
+
   build-system = [
     hatchling
   ];
