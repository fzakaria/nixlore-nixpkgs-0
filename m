From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.aiosendspin: set version
Date: Sat, 17 Jan 2026 00:13:37 +0000
Message-ID: <480857.patch.bea9e308a86f@nixpkgs.nixlore.dev>
In-Reply-To: <480857@nixpkgs.nixlore.dev>
References: <480857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480857/commits/bea9e308a86f80f21ad33bf5fc1a905fcedfddac
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiosendspin/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/aiosendspin/default.nix b/pkgs/development/python-modules/aiosendspin/default.nix
index 752a8aeaf527..148de20f5905 100644
--- a/pkgs/development/python-modules/aiosendspin/default.nix
+++ b/pkgs/development/python-modules/aiosendspin/default.nix
@@ -30,6 +30,12 @@ buildPythonPackage rec {
     hash = "sha256-3vTEfXeFqouPswRKST/9U7yg9ah7J9m2KAMoxaBZNR0=";
   };
 
+  # https://github.com/Sendspin/aiosendspin/blob/1.2.0/pyproject.toml#L7
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'version = "0.0.0"' 'version = "${version}"'
+  '';
+
   build-system = [
     setuptools
   ];
