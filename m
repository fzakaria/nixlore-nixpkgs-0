From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] obs-studio-plugins.obs-teleport: move env variable into env for structuredAttrs
Date: Mon, 25 May 2026 14:17:43 +0000
Message-ID: <524036.patch.f379d4b537d1@nixpkgs.nixlore.dev>
In-Reply-To: <524036@nixpkgs.nixlore.dev>
References: <524036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524036/commits/f379d4b537d1995fff0948e6129c1d6bacb883d5
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/obs-teleport/default.nix       | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-teleport/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-teleport/default.nix
index 63d0fe98aeb2..db946836d538 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-teleport/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-teleport/default.nix
@@ -30,8 +30,10 @@ buildGoModule rec {
     "-w"
   ];
 
-  CGO_CFLAGS = "-I${obs-studio}/include/obs";
-  CGO_LDFLAGS = "-L${obs-studio}/lib -lobs -lobs-frontend-api";
+  env = {
+    CGO_CFLAGS = "-I${obs-studio}/include/obs";
+    CGO_LDFLAGS = "-L${obs-studio}/lib -lobs -lobs-frontend-api";
+  };
 
   buildPhase = ''
     runHook preBuild
