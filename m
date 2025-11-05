From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zeekscript: set updateScript
Date: Wed, 05 Nov 2025 22:23:20 +0000
Message-ID: <458965.patch.1533784e18d7@nixpkgs.nixlore.dev>
In-Reply-To: <458965@nixpkgs.nixlore.dev>
References: <458965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458965/commits/1533784e18d7f65fa821cee4823296b59d3db74d
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream doesn't seem to be tagging releases anymore.
---
 pkgs/by-name/ze/zeekscript/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ze/zeekscript/package.nix b/pkgs/by-name/ze/zeekscript/package.nix
index 1570a8149ee9..3bb3567c1da8 100644
--- a/pkgs/by-name/ze/zeekscript/package.nix
+++ b/pkgs/by-name/ze/zeekscript/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3,
   fetchFromGitHub,
+  unstableGitUpdater,
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -35,6 +36,8 @@ python3.pkgs.buildPythonApplication rec {
     "zeekscript"
   ];
 
+  passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
+
   meta = {
     description = "Zeek script formatter and analyzer";
     homepage = "https://github.com/zeek/zeekscript";
