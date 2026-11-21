From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] endgame-singularity: fix update script
Date: Sat, 21 Nov 2026 18:39:26 +0000
Message-ID: <591406.patch.7235cf52106b@nixpkgs.nixlore.dev>
In-Reply-To: <591406@nixpkgs.nixlore.dev>
References: <591406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591406/commits/7235cf52106b7d26a733702f07dfe487e6b7820f
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/en/endgame-singularity/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/en/endgame-singularity/package.nix b/pkgs/by-name/en/endgame-singularity/package.nix
index 9241278a5905..8cd184df8832 100644
--- a/pkgs/by-name/en/endgame-singularity/package.nix
+++ b/pkgs/by-name/en/endgame-singularity/package.nix
@@ -31,6 +31,9 @@ python3.pkgs.buildPythonApplication {
   srcs = [ main_src ] ++ lib.optional enableDefaultMusicPack music_src;
   sourceRoot = main_src.name;
 
+  # Lets nix-update find the version and hash to update, as there is no single src
+  passthru.src = main_src;
+
   postPatch = ''
     substituteInPlace setup.py \
       --replace-fail "pygame>=2.5.2" "pygame-ce"
