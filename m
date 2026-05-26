From: "Bobbe" <maxschlecht@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klipper: stop using deprecated --replace argument
Date: Tue, 26 May 2026 13:33:24 +0000
Message-ID: <524451.patch.a62549daf779@nixpkgs.nixlore.dev>
In-Reply-To: <524451@nixpkgs.nixlore.dev>
References: <524451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524451/commits/a62549daf779235eb3f7037720a1f1c6add496fa
X-GitHub-Login: 30350n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/klipper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
index 559eb44f74f3..b473d8d2cdb2 100644
--- a/pkgs/servers/klipper/default.nix
+++ b/pkgs/servers/klipper/default.nix
@@ -77,12 +77,12 @@ stdenv.mkDerivation rec {
   postPatch = ''
     for file in klippy.py console.py parsedump.py; do
       substituteInPlace $file \
-        --replace '/usr/bin/env python2' '/usr/bin/env python'
+        --replace-warn '/usr/bin/env python2' '/usr/bin/env python'
     done
 
     # needed for cross compilation
     substituteInPlace ./chelper/__init__*.py \
-      --replace 'GCC_CMD = "gcc"' 'GCC_CMD = "${stdenv.cc.targetPrefix}cc"'
+      --replace-warn 'GCC_CMD = "gcc"' 'GCC_CMD = "${stdenv.cc.targetPrefix}cc"'
   '';
 
   pythonInterpreter =
