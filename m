From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pa_applet: fix build with gcc 15
Date: Sat, 07 Nov 2026 15:04:08 +0000
Message-ID: <584530.patch.701bc40cc73d@nixpkgs.nixlore.dev>
In-Reply-To: <584530@nixpkgs.nixlore.dev>
References: <584530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584530/commits/701bc40cc73d34a12bd102430ab4a974fcd70d31
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build uses -Werror and fails with
-Werror=unused-but-set-variable in pulse_glue.c.

Hydra build: https://hydra.nixos.org/build/350898289

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/pa/pa_applet/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/pa_applet/package.nix b/pkgs/by-name/pa/pa_applet/package.nix
index 607d50e27c64..4cbe217f4270 100644
--- a/pkgs/by-name/pa/pa_applet/package.nix
+++ b/pkgs/by-name/pa/pa_applet/package.nix
@@ -43,7 +43,10 @@ stdenv.mkDerivation {
   '';
 
   # work around a problem related to gtk3 updates
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-error=deprecated-declarations"
+    "-Wno-error=unused-but-set-variable"
+  ];
 
   postInstall = "";
 
