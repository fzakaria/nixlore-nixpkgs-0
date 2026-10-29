From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dnspython: relax uv_build dependency
Date: Thu, 29 Oct 2026 15:11:57 +0000
Message-ID: <580551.patch.904d6509f33e@nixpkgs.nixlore.dev>
In-Reply-To: <580551@nixpkgs.nixlore.dev>
References: <580551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580551/commits/904d6509f33eb000ec6afb419d2ead4468ee9140
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dnspython/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/dnspython/default.nix b/pkgs/development/python-modules/dnspython/default.nix
index 9eece529b0a5..a14fa6fc7f25 100644
--- a/pkgs/development/python-modules/dnspython/default.nix
+++ b/pkgs/development/python-modules/dnspython/default.nix
@@ -47,6 +47,11 @@ buildPythonPackage rec {
     "test_misc_good_WKS_text"
   ];
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'uv_build>=0.9.21,<0.13.0' "uv_build"
+  '';
+
   # disable network on all builds (including darwin)
   # see https://github.com/NixOS/nixpkgs/issues/356803
   preCheck = ''
