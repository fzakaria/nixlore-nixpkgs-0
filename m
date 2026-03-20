From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cyvest: fix build
Date: Fri, 20 Mar 2026 00:34:37 +0000
Message-ID: <501478.patch.0e25389a603f@nixpkgs.nixlore.dev>
In-Reply-To: <501478@nixpkgs.nixlore.dev>
References: <501478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501478/commits/0e25389a603f5c156bac292a35a5b3566af6e67e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cyvest/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/cyvest/default.nix b/pkgs/development/python-modules/cyvest/default.nix
index fdd7759ac663..fc1f7866ba60 100644
--- a/pkgs/development/python-modules/cyvest/default.nix
+++ b/pkgs/development/python-modules/cyvest/default.nix
@@ -25,6 +25,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-FoQxhQHV1VuLfCsi3eRtxhFhuiHOtRDQc8+bhln+MOQ=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.9.8,<0.10.0" "uv_build"
+  '';
+
   pythonRelaxDeps = [ "pydantic" ];
 
   build-system = [ uv-build ];
