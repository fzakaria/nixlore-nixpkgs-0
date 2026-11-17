From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/21] python3Packages.cynthion: run python with -P
Date: Tue, 17 Nov 2026 18:55:57 +0000
Message-ID: <589612.patch.483e7430497f@nixpkgs.nixlore.dev>
In-Reply-To: <589612@nixpkgs.nixlore.dev>
References: <589612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589612/commits/483e7430497fc4b71137b58700fa54b7dfb57c29
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python puts the directory of the script at the front of sys.path.
The script is a file at the root of the store, so sys.path[0] is /nix/store.
The first import then lists all of /nix/store.
In some sandboxes, that listing takes many minutes.
The -P flag tells Python not to add the script directory to sys.path.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/python-modules/cynthion/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cynthion/default.nix b/pkgs/development/python-modules/cynthion/default.nix
index 12c528796b85..a1d6aa4510ee 100644
--- a/pkgs/development/python-modules/cynthion/default.nix
+++ b/pkgs/development/python-modules/cynthion/default.nix
@@ -106,7 +106,7 @@ buildPythonPackage {
       # `cynthion flash` looks for them.
       export BUILD_GATEWARE_MAX_WORKERS="''${NIX_BUILD_CORES:-1}"
       PYTHONPATH="$out/${python.sitePackages}''${PYTHONPATH:+:$PYTHONPATH}" \
-        python ${./build_gateware.py} "${assets}"
+        python -P ${./build_gateware.py} "${assets}"
 
       # Install the moondancer SoC firmware for `cynthion flash facedancer`.
       install -Dm444 ${moondancer}/bin/moondancer.bin "${assets}/moondancer.bin"
