From: "BeLeap" <beleap@beleap.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] joplin-desktop: use nixpkgs Yarn and skip Electron installer
Date: Sun, 13 Sep 2026 07:22:30 +0000
Message-ID: <562806.patch.29d2812b7e28@nixpkgs.nixlore.dev>
In-Reply-To: <562806@nixpkgs.nixlore.dev>
References: <562806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562806/commits/29d2812b7e28ca93dd829624d85fc13805d73cf9
X-GitHub-Login: BeLeap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the patched offline Yarn and avoid Joplin\u2019s networked Electron installer.

Assisted-by: pi 0.85.1 (openai-codex model)
---
 pkgs/by-name/jo/joplin-desktop/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/jo/joplin-desktop/package.nix b/pkgs/by-name/jo/joplin-desktop/package.nix
index 2e016c1a4083..86c3c59344d5 100644
--- a/pkgs/by-name/jo/joplin-desktop/package.nix
+++ b/pkgs/by-name/jo/joplin-desktop/package.nix
@@ -101,9 +101,15 @@ stdenv.mkDerivation (finalAttrs: {
     # before we can patchShebangs additional paths (see buildPhase).
     # https://github.com/NixOS/nixpkgs/blob/3cd051861c41df675cee20153bfd7befee120a98/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-config-hook.sh#L83
     YARN_ENABLE_SCRIPTS = 0;
+
+    # Use nixpkgs' patched offline Yarn instead of Joplin's vendored Yarn.
+    YARN_IGNORE_PATH = 1;
   };
 
   postPatch = ''
+    # Nixpkgs provides Electron; don't run Joplin's networked Electron installer.
+    sed -i "/^[[:space:]]*'installElectron',$/d" packages/app-desktop/gulpfile.ts
+
     # Don't automatically build everything
     sed -i '/postinstall/d' package.json
     # Don't install onenote-converter subpackage deps
