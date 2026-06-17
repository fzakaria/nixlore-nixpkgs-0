From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-cors: actually use the current version value
Date: Wed, 17 Jun 2026 12:29:36 +0000
Message-ID: <532654.patch.fd87f9c6f0a9@nixpkgs.nixlore.dev>
In-Reply-To: <532654@nixpkgs.nixlore.dev>
References: <532654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532654/commits/fd87f9c6f0a9d21cf5b6f3017939e519fdecc81e
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-cors/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/flask-cors/default.nix b/pkgs/development/python-modules/flask-cors/default.nix
index 0f8510073034..a5c9fbbafa47 100644
--- a/pkgs/development/python-modules/flask-cors/default.nix
+++ b/pkgs/development/python-modules/flask-cors/default.nix
@@ -24,6 +24,13 @@ buildPythonPackage rec {
     hash = "sha256-9WlD5Qd0WiBDrVHf5nT1qAK2gtYavlPnY7qFkiAgxws=";
   };
 
+  # actually use the current version value
+  # taken from .github/workflows/on-release-main.yml
+  postPatch = ''
+    sed -i "s/^version = \".*\"/version = \"$version\"/" pyproject.toml
+    sed -i "s/__version__ .*/__version__ = \"$version\"/" flask_cors/version.py
+  '';
+
   build-system = [
     setuptools
   ];
