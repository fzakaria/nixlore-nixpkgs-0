From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fsuae: fix update script
Date: Sun, 22 Nov 2026 14:50:01 +0000
Message-ID: <591754.patch.5d5f0404a659@nixpkgs.nixlore.dev>
In-Reply-To: <591754@nixpkgs.nixlore.dev>
References: <591754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591754/commits/5d5f0404a659c4f65ae9b841027177b1d9301abc
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/fs/fsuae/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fs/fsuae/package.nix b/pkgs/by-name/fs/fsuae/package.nix
index c7d9c146f224..d7bd335aea14 100644
--- a/pkgs/by-name/fs/fsuae/package.nix
+++ b/pkgs/by-name/fs/fsuae/package.nix
@@ -70,7 +70,10 @@ stdenv.mkDerivation (finalAttrs: {
     strip-nondeterminism --type zip $out/share/fs-uae/fs-uae.dat
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    # Upstream also tags development versions, only follow releases
+    extraArgs = [ "--use-github-releases" ];
+  };
 
   meta = {
     homepage = "https://fs-uae.net";
