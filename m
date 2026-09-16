From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timekpr: 0.5.8 -> 0.5.10
Date: Wed, 16 Sep 2026 14:28:13 +0000
Message-ID: <563925.patch.5dd0c7c74983@nixpkgs.nixlore.dev>
In-Reply-To: <563925@nixpkgs.nixlore.dev>
References: <563925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563925/commits/5dd0c7c74983092ffd2adb57071c62933f4e86f3
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream rewrote configuration handling to stop using configparser, which
fixes the daemon dying on startup under Python 3.14: configparser now rejects
keys containing the delimiter, and 0.5.8 wrote its commented config template
through it.

0.5.10 also turned bin/timekpr{a,c,d} from Python scripts into /bin/sh
launchers that exec /usr/bin/python3, so patch that path as well.

Assisted-by: Claude Code (Opus 5)
---
 pkgs/by-name/ti/timekpr/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/timekpr/package.nix b/pkgs/by-name/ti/timekpr/package.nix
index 5248b0546b4f..9cb5bfdc183a 100644
--- a/pkgs/by-name/ti/timekpr/package.nix
+++ b/pkgs/by-name/ti/timekpr/package.nix
@@ -13,12 +13,12 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "timekpr";
-  version = "0.5.8";
+  version = "0.5.10";
 
   src = fetchgit {
     url = "https://git.launchpad.net/timekpr-next";
     tag = "v${version}";
-    hash = "sha256-Y0jAKl553HjoP59wJnKBKq4Ogko1cs8uazW2dy7AlBo=";
+    hash = "sha256-0vIMWIGVuyqU/eV9NmUvbBRwmONHgcmoqzPUI0XfCa0=";
   };
 
   buildInputs = [
@@ -71,6 +71,10 @@ python3Packages.buildPythonApplication rec {
       substituteInPlace bin/* **/*.py resource/server/systemd/timekpr.service \
         --replace-quiet /usr/lib/python3/dist-packages "$out"/${lib.escapeShellArg python3Packages.python.sitePackages}
 
+      # bin/* are /bin/sh launchers that exec /usr/bin/python3 in their body, which patchShebangs does not rewrite.
+      substituteInPlace bin/* \
+        --replace-fail /usr/bin/python3 ${lib.escapeShellArg python3Packages.python.interpreter}
+
       substituteInPlace **/*.desktop **/*.policy **/*.service \
         --replace-fail /usr/bin/timekpr "$out"/bin/timekpr
 
