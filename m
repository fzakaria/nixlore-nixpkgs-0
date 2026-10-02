From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] heroic-unwrapped: fix non-Steam shortcuts
Date: Fri, 02 Oct 2026 22:14:08 +0000
Message-ID: <569601.patch.35f36c0785a4@nixpkgs.nixlore.dev>
In-Reply-To: <569601@nixpkgs.nixlore.dev>
References: <569601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569601/commits/35f36c0785a4f0a60eb35bbe54ebe3e807e6866b
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fix-non-steam-shortcuts.patch              | 18 ++++++++++++++++++
 pkgs/by-name/he/heroic-unwrapped/package.nix   |  5 +++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/he/heroic-unwrapped/fix-non-steam-shortcuts.patch

diff --git a/pkgs/by-name/he/heroic-unwrapped/fix-non-steam-shortcuts.patch b/pkgs/by-name/he/heroic-unwrapped/fix-non-steam-shortcuts.patch
new file mode 100644
index 000000000000..50fe58225b9d
--- /dev/null
+++ b/pkgs/by-name/he/heroic-unwrapped/fix-non-steam-shortcuts.patch
@@ -0,0 +1,18 @@
+diff --git a/src/backend/shortcuts/nonesteamgame/nonesteamgame.ts b/src/backend/shortcuts/nonesteamgame/nonesteamgame.ts
+index 41730f1..495282b 100644
+--- a/src/backend/shortcuts/nonesteamgame/nonesteamgame.ts
++++ b/src/backend/shortcuts/nonesteamgame/nonesteamgame.ts
+@@ -326,11 +326,8 @@ async function buildShortcutEntryConfig(gameInfo: GameInfo): Promise<{
+     // parameters out). The best we can do here is search for an
+     // `heroic` wrapper executable (which these types of packages make
+     // available) and launch it
+-    const heroicWrapper = await searchForExecutableOnPath('heroic')
+-    if (heroicWrapper) {
+-      exe = `"${heroicWrapper}"`
+-      startDir = `"${dirname(heroicWrapper)}"`
+-    }
++    exe = `"heroic"`
++    startDir = `"${userHome}"`
+   }
+ 
+   if (isFlatpak) {
diff --git a/pkgs/by-name/he/heroic-unwrapped/package.nix b/pkgs/by-name/he/heroic-unwrapped/package.nix
index 9f792c422df3..e1bec71dc338 100644
--- a/pkgs/by-name/he/heroic-unwrapped/package.nix
+++ b/pkgs/by-name/he/heroic-unwrapped/package.nix
@@ -59,6 +59,11 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
   ];
 
+  patches = [
+    # Make Heroic create Steam shortcuts (to non-steam games) with the correct path to heroic.
+    ./fix-non-steam-shortcuts.patch
+  ];
+
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
   buildPhase = ''
