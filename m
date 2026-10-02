From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pihole-ftl: fix build by disabling some warnings
Date: Fri, 02 Oct 2026 14:17:45 +0000
Message-ID: <569464.patch.fdd685430c78@nixpkgs.nixlore.dev>
In-Reply-To: <569464@nixpkgs.nixlore.dev>
References: <569464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569464/commits/fdd685430c789a3c6167a7182352f837fdbc1953
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pihole-ftl/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pi/pihole-ftl/package.nix b/pkgs/by-name/pi/pihole-ftl/package.nix
index b8ab451e56e0..7fe5bb685ab7 100644
--- a/pkgs/by-name/pi/pihole-ftl/package.nix
+++ b/pkgs/by-name/pi/pihole-ftl/package.nix
@@ -46,6 +46,11 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "STATIC" stdenv.hostPlatform.isStatic)
   ];
 
+  env.NIX_CFLAGS_COMPILE = ''
+    -Wno-stringop-overread
+    -Wno-unused-but-set-variable
+  '';
+
   postPatch = ''
     substituteInPlace src/version.c.in \
       --replace-fail "@GIT_VERSION@" "v${finalAttrs.version}" \
