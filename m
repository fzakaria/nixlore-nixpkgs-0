From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.radios: relax pycountry version constraint
Date: Mon, 23 Mar 2026 17:21:23 +0000
Message-ID: <502729.patch.bd7440b03d77@nixpkgs.nixlore.dev>
In-Reply-To: <502729@nixpkgs.nixlore.dev>
References: <502729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502729/commits/bd7440b03d7721bc263aaf5df9550dd5eac96c7e
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pycountry was updated from 24.6.1 to 26.2.16 (#491301), but radios
pins pycountry to ^24.0.0 (i.e. <25). The only pycountry API radios
uses is countries.get(alpha_2=...), which is unchanged in v26.

Upstream has an open PR to bump the constraint (frenck/python-radios#1483)
but no release yet.

Use pythonRelaxDepsHook to drop the upper bound until upstream releases.
---
 pkgs/development/python-modules/radios/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/radios/default.nix b/pkgs/development/python-modules/radios/default.nix
index ed4ec2d5cb0e..0ef264185cd6 100644
--- a/pkgs/development/python-modules/radios/default.nix
+++ b/pkgs/development/python-modules/radios/default.nix
@@ -35,6 +35,8 @@ buildPythonPackage rec {
       --replace-fail 'version = "0.0.0"' 'version = "${version}"'
   '';
 
+  pythonRelaxDeps = [ "pycountry" ];
+
   build-system = [
     poetry-core
   ];
