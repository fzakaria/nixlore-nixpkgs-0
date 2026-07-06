From: "George Huebner" <ghuebner@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] verilator: fix build on darwin
Date: Mon, 06 Jul 2026 19:48:03 +0000
Message-ID: <539058.patch.d1196d079c13@nixpkgs.nixlore.dev>
In-Reply-To: <539058@nixpkgs.nixlore.dev>
References: <539058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539058/commits/d1196d079c13dbe0841604efaa9d3cc6b092ef55
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/verilator/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ve/verilator/package.nix b/pkgs/by-name/ve/verilator/package.nix
index 765730487591..ccf1decd5fff 100644
--- a/pkgs/by-name/ve/verilator/package.nix
+++ b/pkgs/by-name/ve/verilator/package.nix
@@ -74,6 +74,9 @@ stdenv.mkDerivation (finalAttrs: {
     ci/* ci/docker/run/* ci/docker/run/hooks/* ci/docker/buildenv/build.sh
     # verilator --gdbbt uses /bin/sh to test if gdb works.
     substituteInPlace bin/verilator --replace-fail "/bin/sh" "${bash}/bin/sh"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace src/flexfix --replace-fail 'platform.system() == "Darwin"' 'False'
   '';
   # grep '^#!/' -R . | grep -v /nix/store | less
   # (in nix-shell after patchPhase)
