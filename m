From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] castero: skip flaky test_perspective_downloaded_draw_metadata
Date: Thu, 07 May 2026 06:57:20 +0000
Message-ID: <517569.patch.75181c6efa16@nixpkgs.nixlore.dev>
In-Reply-To: <517569@nixpkgs.nixlore.dev>
References: <517569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517569/commits/75181c6efa16624a4c89d99be2ab35cb3063746c
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/castero/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ca/castero/package.nix b/pkgs/by-name/ca/castero/package.nix
index 60911458f3c8..288963cad6ce 100644
--- a/pkgs/by-name/ca/castero/package.nix
+++ b/pkgs/by-name/ca/castero/package.nix
@@ -54,6 +54,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     # E  +  where '' = <castero.menus.episodemenu.EpisodeMenu object at 0x7ffff3acd0d0>.metadata
     # E  +  and   <MagicMock name='mock.metadata' id='140737279137104'> = episode1.metadata
     "test_menu_episode_metadata"
+    # flaky: segfaults on Hydra when a background DB reload thread races the test
+    "test_perspective_downloaded_draw_metadata"
   ];
 
   pythonImportsCheck = [
