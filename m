From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.daqp: 0.8.4 -> 0.9.1
Date: Wed, 15 Jul 2026 12:40:34 +0000
Message-ID: <542223.patch.deb4bc8dd7d1@nixpkgs.nixlore.dev>
In-Reply-To: <542223@nixpkgs.nixlore.dev>
References: <542223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542223/commits/deb4bc8dd7d17a0ca9ffad5460edb17aae25248e
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/daqp/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/daqp/default.nix b/pkgs/development/python-modules/daqp/default.nix
index 8bb73ad78bda..64400265384f 100644
--- a/pkgs/development/python-modules/daqp/default.nix
+++ b/pkgs/development/python-modules/daqp/default.nix
@@ -9,21 +9,20 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "daqp";
-  version = "0.8.4";
+  version = "0.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "darnstrom";
     repo = "daqp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UakuHHsz4LXDfI7+VT5TO+jg90gpgu3lTJL8RGhtODQ=";
+    hash = "sha256-ms+N/m33zqO0qgtQykOI++eCkDPf50qf8lbi+tO5ae0=";
   };
 
   # Don't try to `rmtree` to "Cleanup C-source"
-  # TODO: to update on next release, master already has `if daqp_src_exists:`
   postPatch = ''
     substituteInPlace setup.py --replace-fail \
-      "if src_path.exists():" \
+      "if daqp_src_exists:" \
       "if False:"
   '';
 
