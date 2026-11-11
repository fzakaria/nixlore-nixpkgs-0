From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.rbtools: fix version metadata
Date: Wed, 11 Nov 2026 20:25:09 +0000
Message-ID: <586890.patch.fa6b2006ec7b@nixpkgs.nixlore.dev>
In-Reply-To: <586890@nixpkgs.nixlore.dev>
References: <586890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586890/commits/fa6b2006ec7b7e211533de46537cb92467e07758
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cause: setup.cfg sets `tag_build = .dev`, so the built wheel is versioned 5.2.1.dev0 and pythonMetadataCheckPhase fails against 5.2.1. The same setting is still present in release-5.3, release-7.0 and upstream master.

Fix: drop the `.dev` tag in postPatch.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/development/python-modules/rbtools/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/rbtools/default.nix b/pkgs/development/python-modules/rbtools/default.nix
index 69ee8a2007a7..29d9845dc686 100644
--- a/pkgs/development/python-modules/rbtools/default.nix
+++ b/pkgs/development/python-modules/rbtools/default.nix
@@ -36,6 +36,10 @@ buildPythonPackage rec {
     hash = "sha256-Ci9lHlP2X95y7ldHBbqb5qWozPj3TJ0AxeVhqzVsdFA=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.cfg --replace-fail "tag_build = .dev" "tag_build ="
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
