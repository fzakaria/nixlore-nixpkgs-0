From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyslurm: mark broken on slurm version mismatch
Date: Mon, 07 Dec 2026 06:45:47 +0000
Message-ID: <598633.patch.08613b5e76e3@nixpkgs.nixlore.dev>
In-Reply-To: <598633@nixpkgs.nixlore.dev>
References: <598633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598633/commits/08613b5e76e353bee653720481402c1aa3e645bd
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyslurm/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pyslurm/default.nix b/pkgs/development/python-modules/pyslurm/default.nix
index 166324f5e57c..7dbf341df233 100644
--- a/pkgs/development/python-modules/pyslurm/default.nix
+++ b/pkgs/development/python-modules/pyslurm/default.nix
@@ -39,5 +39,9 @@ buildPythonPackage (finalAttrs: {
     description = "Python bindings to Slurm";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.linux;
+    # setup.py rejects any Slurm release other than the one it was written for
+    broken =
+      lib.versions.majorMinor finalAttrs.version
+      != lib.versions.majorMinor (lib.replaceStrings [ "-" ] [ "." ] slurm.version);
   };
 })
