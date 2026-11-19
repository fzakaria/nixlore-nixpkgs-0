From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snort: fix build with gcc 16
Date: Thu, 19 Nov 2026 22:07:58 +0000
Message-ID: <590628.patch.8d78785c310a@nixpkgs.nixlore.dev>
In-Reply-To: <590628@nixpkgs.nixlore.dev>
References: <590628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590628/commits/8d78785c310a6dc82692f8a739a067767879443c
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sn/snort/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sn/snort/package.nix b/pkgs/by-name/sn/snort/package.nix
index 00443e0cc83f..7bd618a18637 100644
--- a/pkgs/by-name/sn/snort/package.nix
+++ b/pkgs/by-name/sn/snort/package.nix
@@ -49,6 +49,12 @@ stdenv.mkDerivation (finalAttrs: {
     xz
   ];
 
+  # appid_log is defined inline in one file but called from others; GCC 16 no longer emits it
+  postPatch = ''
+    substituteInPlace src/network_inspectors/appid/appid_debug.cc \
+      --replace-fail "inline void appid_log(" "void appid_log("
+  '';
+
   enableParallelBuilding = true;
 
   passthru.updateScript = nix-update-script { };
