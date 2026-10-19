From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] voicevox-engine: fix build with structuredAttrs
Date: Mon, 19 Oct 2026 21:01:11 +0000
Message-ID: <576120.patch.8b35c631dca2@nixpkgs.nixlore.dev>
In-Reply-To: <576120@nixpkgs.nixlore.dev>
References: <576120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576120/commits/8b35c631dca231fdb4a03ba30cf161f85c8c1702
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/voicevox-engine/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vo/voicevox-engine/package.nix b/pkgs/by-name/vo/voicevox-engine/package.nix
index 7f9aa888b195..d0df79fed324 100644
--- a/pkgs/by-name/vo/voicevox-engine/package.nix
+++ b/pkgs/by-name/vo/voicevox-engine/package.nix
@@ -78,7 +78,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
   '';
 
   makeWrapperArgs = [
-    ''--add-flags "--voicelib_dir=${voicevox-core.wrapped}/lib"''
+    "--add-flag"
+    "--voicelib_dir=${voicevox-core.wrapped}/lib"
   ];
 
   preCheck = ''
