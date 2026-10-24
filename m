From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ubootPythonTools.binman: fix build
Date: Sat, 24 Oct 2026 21:33:35 +0000
Message-ID: <578510.patch.aec91d835f9b@nixpkgs.nixlore.dev>
In-Reply-To: <578510@nixpkgs.nixlore.dev>
References: <578510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578510/commits/aec91d835f9b688bf38eb0af8b627ded76dd0c18
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same as dtoc: libfdt is installed without dist-info metadata, so the
runtime deps check can't find pylibfdt.

Assisted-by: claude-opus-5-5
---
 pkgs/misc/uboot/python.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/misc/uboot/python.nix b/pkgs/misc/uboot/python.nix
index 2df86f451952..a9bb1fa9e307 100644
--- a/pkgs/misc/uboot/python.nix
+++ b/pkgs/misc/uboot/python.nix
@@ -131,6 +131,9 @@ rec {
           u_boot_pylib
         ];
 
+      # libfdt (dtc) is installed by meson without dist-info metadata
+      pythonRemoveDeps = [ "pylibfdt" ];
+
       preFixup = ''
         wrapProgram "$out/bin/binman" --prefix PATH : "${lib.makeBinPath btools}"
       '';
