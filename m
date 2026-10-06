From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pynitrokey: fix PIV applet
Date: Tue, 06 Oct 2026 07:33:42 +0000
Message-ID: <570794.patch.d056516a40f0@nixpkgs.nixlore.dev>
In-Reply-To: <570794@nixpkgs.nixlore.dev>
References: <570794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570794/commits/d056516a40f064be88c0df7eba6992ff7c2f78df
X-GitHub-Login: nixpkgs-ci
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
(cherry picked from commit dd9e5729b3e3d5c8d55eadbd0ba91393beacb2e6)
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
