From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gpg: fix build with swig 4.5
Date: Fri, 20 Nov 2026 22:59:42 +0000
Message-ID: <591057.patch.5c5d23871509@nixpkgs.nixlore.dev>
In-Reply-To: <591057@nixpkgs.nixlore.dev>
References: <591057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591057/commits/5c5d23871509dbcc0c40eef3a9cfbe6434ecd65d
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gpg/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/gpg/default.nix b/pkgs/development/python-modules/gpg/default.nix
index 6e2f0991315b..4892a8393298 100644
--- a/pkgs/development/python-modules/gpg/default.nix
+++ b/pkgs/development/python-modules/gpg/default.nix
@@ -20,6 +20,13 @@ buildPythonPackage rec {
     hash = "sha256-B+EmVkj/UdojjJr3oYs/HcewxmtPIacvJ8dLOWzTM20=";
   };
 
+  patches = [
+    (fetchurl {
+      url = "https://src.fedoraproject.org/rpms/gpgmepy/raw/e9a499ec29dace6e5942e9b58b406920f3d7b8b4/f/0001-Drop-Python-2-compatibility.patch";
+      hash = "sha256-qJ8hDTghRmRSV9qe1CkLWtk1ZMx1NdUqe4D2hWhzYak=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail ', "swig"' ""
