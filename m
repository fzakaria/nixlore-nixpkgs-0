From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] heroic-unwrapped: run upstream tests
Date: Sun, 08 Nov 2026 02:46:16 +0000
Message-ID: <584805.patch.82c2e1b487fe@nixpkgs.nixlore.dev>
In-Reply-To: <584805@nixpkgs.nixlore.dev>
References: <584805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584805/commits/82c2e1b487fe9099880c964ae624254f2e32d347
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run upstream's jest suite. Some tests create directories two levels
above tmpdir(), so point TMPDIR at writableTmpDirAsHomeHook's nested
$HOME. Adapt the non-steam shortcut test to our patch, which no longer
searches PATH for the heroic wrapper.

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../fix-non-steam-shortcuts.patch             | 23 ++++++++++++++++++-
 pkgs/by-name/he/heroic-unwrapped/package.nix  | 15 ++++++++++++
 2 files changed, 37 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/heroic-unwrapped/fix-non-steam-shortcuts.patch b/pkgs/by-name/he/heroic-unwrapped/fix-non-steam-shortcuts.patch
index 50fe58225b9d..1a65e3020e7c 100644
--- a/pkgs/by-name/he/heroic-unwrapped/fix-non-steam-shortcuts.patch
+++ b/pkgs/by-name/he/heroic-unwrapped/fix-non-steam-shortcuts.patch
@@ -1,5 +1,26 @@
+diff --git a/src/backend/shortcuts/nonesteamgame/__tests__/nonesteamgame.test.ts b/src/backend/shortcuts/nonesteamgame/__tests__/nonesteamgame.test.ts
+index eaf0cee..8dade05 100644
+--- a/src/backend/shortcuts/nonesteamgame/__tests__/nonesteamgame.test.ts
++++ b/src/backend/shortcuts/nonesteamgame/__tests__/nonesteamgame.test.ts
+@@ -263,7 +263,7 @@ describe('NonSteamGame', () => {
+     }
+   })
+ 
+-  test('Searches for Heroic wrapper if executable is not `heroic`', async () => {
++  test('Uses the heroic wrapper on PATH if executable is not `heroic`', async () => {
+     const game = makeGameMock()
+ 
+     const getPathSpy = jest
+@@ -274,6 +274,6 @@ describe('NonSteamGame', () => {
+     await addNonSteamGame(game)
+ 
+     expect(getPathSpy).toHaveBeenCalled()
+-    expect(searchExeSpy).toHaveBeenCalledWith('heroic')
++    expect(searchExeSpy).not.toHaveBeenCalledWith('heroic')
+   })
+ })
 diff --git a/src/backend/shortcuts/nonesteamgame/nonesteamgame.ts b/src/backend/shortcuts/nonesteamgame/nonesteamgame.ts
-index 41730f1..495282b 100644
+index 41730f1..885a78d 100644
 --- a/src/backend/shortcuts/nonesteamgame/nonesteamgame.ts
 +++ b/src/backend/shortcuts/nonesteamgame/nonesteamgame.ts
 @@ -326,11 +326,8 @@ async function buildShortcutEntryConfig(gameInfo: GameInfo): Promise<{
diff --git a/pkgs/by-name/he/heroic-unwrapped/package.nix b/pkgs/by-name/he/heroic-unwrapped/package.nix
index badc3a3636f8..9ff8ea689b66 100644
--- a/pkgs/by-name/he/heroic-unwrapped/package.nix
+++ b/pkgs/by-name/he/heroic-unwrapped/package.nix
@@ -11,6 +11,7 @@
   nodejs,
   python3,
   makeWrapper,
+  writableTmpDirAsHomeHook,
   # Electron updates can break Heroic, so try to use same version as upstream.
   # If the used electron version is higher than upstream's then the node-abi package might need to be updated
   electron_43,
@@ -59,6 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
   ];
 
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
   patches = [
     # Make Heroic create Steam shortcuts (to non-steam games) with the correct path to heroic.
     ./fix-non-steam-shortcuts.patch
@@ -83,6 +86,18 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postBuild
   '';
 
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+
+    # Tests create directories two levels above tmpdir(), so use the hook's nested $HOME.
+    export TMPDIR="$HOME"
+    pnpm --offline test:ci
+
+    runHook postCheck
+  '';
+
   # --disable-gpu-compositing is to work around upstream bug
   # https://github.com/electron/electron/issues/32317
   installPhase = ''
