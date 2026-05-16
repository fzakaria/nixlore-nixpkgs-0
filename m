From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aacgain: use getopts provided by the system
Date: Sat, 16 May 2026 12:55:24 +0000
Message-ID: <520904.patch.e8dc622bd69a@nixpkgs.nixlore.dev>
In-Reply-To: <520904@nixpkgs.nixlore.dev>
References: <520904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520904/commits/e8dc622bd69a04889df49ca31886dda4253c32c0
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the vendored getopts version is really old and fails builds on darwin.
---
 pkgs/by-name/aa/aacgain/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/aa/aacgain/package.nix b/pkgs/by-name/aa/aacgain/package.nix
index 453d3a0e9c84..8ecde4be226e 100644
--- a/pkgs/by-name/aa/aacgain/package.nix
+++ b/pkgs/by-name/aa/aacgain/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation {
     libtool
   ];
 
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=narrowing";
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=narrowing -DHAVE_GETOPT_H=1";
 
   passthru.updateScript = nix-update-script {
     extraArgs = [ "--version=branch" ];
