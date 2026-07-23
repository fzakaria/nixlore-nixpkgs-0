From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.uwsgi-chunked: fix version number
Date: Thu, 23 Jul 2026 21:16:26 +0000
Message-ID: <545034.patch.eee63f36b501@nixpkgs.nixlore.dev>
In-Reply-To: <545034@nixpkgs.nixlore.dev>
References: <545034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545034/commits/eee63f36b5017d292eaefd4b3ea94972a82092e3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uwsgi-chunked/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/uwsgi-chunked/default.nix b/pkgs/development/python-modules/uwsgi-chunked/default.nix
index 2bc2834d2f37..5d419fce1c12 100644
--- a/pkgs/development/python-modules/uwsgi-chunked/default.nix
+++ b/pkgs/development/python-modules/uwsgi-chunked/default.nix
@@ -17,6 +17,11 @@ buildPythonPackage rec {
     hash = "sha256-5TNCnQhnT1gAblgs+AAW62HoNDPM54hpxgCnYl07j3I=";
   };
 
+  postPatch = ''
+    substituteInPlace uwsgi_chunked/version.py \
+      --replace-fail "0.1" "${version}"
+  '';
+
   build-system = [ setuptools ];
 
   # requires running containers via docker
