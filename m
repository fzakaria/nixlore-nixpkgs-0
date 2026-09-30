From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pynitrokey: fix PIV applet
Date: Wed, 30 Sep 2026 10:01:36 +0000
Message-ID: <568555.patch.dd9e5729b3e3@nixpkgs.nixlore.dev>
In-Reply-To: <568555@nixpkgs.nixlore.dev>
References: <568555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568555/commits/dd9e5729b3e3d5c8d55eadbd0ba91393beacb2e6
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the tool fails to interact with the PIV applet:

$ nitropy nk3 piv
Command line tool to interact with Nitrokey devices 0.13.0
Critical error:
This command requires the pyscard library that is not available on your system.
Please consult https://docs.nitrokey.com/nitrokeys/nitrokey3/troubleshooting#pyscard-is-not-available for more information

By including the pyscard dependency, the PIV applet interaction
works.

Co-developed-by: xanderio <alex@xanderio.de>
---
 pkgs/by-name/py/pynitrokey/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/py/pynitrokey/package.nix b/pkgs/by-name/py/pynitrokey/package.nix
index c0fb4438251f..a35bc98e044b 100644
--- a/pkgs/by-name/py/pynitrokey/package.nix
+++ b/pkgs/by-name/py/pynitrokey/package.nix
@@ -1,4 +1,8 @@
 { python3 }:
 
 with python3.pkgs;
-toPythonApplication pynitrokey
+toPythonApplication (
+  pynitrokey.overridePythonAttrs (old: {
+    dependencies = old.dependencies ++ pynitrokey.passthru.optional-dependencies.pcsc;
+  })
+)
