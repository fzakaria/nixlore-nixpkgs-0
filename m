From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pcsx2: simplify update script
Date: Mon, 05 Jan 2026 15:41:41 +0000
Message-ID: <477192.patch.915bca560e2c@nixpkgs.nixlore.dev>
In-Reply-To: <477192@nixpkgs.nixlore.dev>
References: <477192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477192/commits/915bca560e2c4dae1bdbc55dd1716b9c6a4d4ac0
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/pc/pcsx2/update.sh | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/pc/pcsx2/update.sh b/pkgs/by-name/pc/pcsx2/update.sh
index 07203fd80e2a..a2fd42ee3516 100755
--- a/pkgs/by-name/pc/pcsx2/update.sh
+++ b/pkgs/by-name/pc/pcsx2/update.sh
@@ -10,7 +10,4 @@ update-source-version pcsx2 \
   --rev=$latestPatchesRev \
   --source-key=pcsx2_patches
 
-latestVersion="`curl "https://api.github.com/repos/PCSX2/pcsx2/releases/latest" \
-  | jq -r ".tag_name[1:]"`"
-
-nix-update pcsx2 --version=$latestVersion
+nix-update pcsx2 --use-github-releases
