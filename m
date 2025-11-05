From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pycurl: support curl 8.17.0+
Date: Wed, 05 Nov 2025 12:57:29 +0000
Message-ID: <458808.patch.c3ee2059dbc4@nixpkgs.nixlore.dev>
In-Reply-To: <458808@nixpkgs.nixlore.dev>
References: <458808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458808/commits/c3ee2059dbc412b3ca33f2ff2f15a224f7bd9888
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes test failure against Curl 8.17.0 and later, as some Kerberos
globals were removed/changed.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/development/python-modules/pycurl/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/pycurl/default.nix b/pkgs/development/python-modules/pycurl/default.nix
index beac9451932a..224a3f9ebe6f 100644
--- a/pkgs/development/python-modules/pycurl/default.nix
+++ b/pkgs/development/python-modules/pycurl/default.nix
@@ -34,6 +34,13 @@ buildPythonPackage rec {
       url = "https://github.com/pycurl/pycurl/commit/eb7f52eeef85feb6c117678d52803050bbdd7bc8.patch";
       hash = "sha256-hdwazS7R9duuMd/7S3SNAxVcToo3GhtyWu/1Q6qTMYc=";
     })
+    # curl 8.17+ compatibility
+    # https://github.com/pycurl/pycurl/pull/909
+    (fetchpatch {
+      name = "pycurl-8.17.0-compat.patch";
+      url = "https://github.com/pycurl/pycurl/commit/ea92e3ca230a3ff3d464cb6816102fa157177aca.patch";
+      hash = "sha256-kmlsG0SFfS9FdRNp8pPgudcWK6hSyD9x5oAedZLgBcY=";
+    })
   ];
 
   preConfigure = ''
