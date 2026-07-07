From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] electron-fiddle: don't try fetching contributors, fix console output
Date: Tue, 07 Jul 2026 21:44:13 +0000
Message-ID: <539390.patch.c1165fc1f599@nixpkgs.nixlore.dev>
In-Reply-To: <539390@nixpkgs.nixlore.dev>
References: <539390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539390/commits/c1165fc1f599597708d7085787be0841b995aca4
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, add passthru.unwrapped for ease of testing
---
 .../dont-fetch-contributors.patch             | 23 +++++++++++++++++++
 pkgs/by-name/el/electron-fiddle/package.nix   |  6 +++++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/el/electron-fiddle/dont-fetch-contributors.patch

diff --git a/pkgs/by-name/el/electron-fiddle/dont-fetch-contributors.patch b/pkgs/by-name/el/electron-fiddle/dont-fetch-contributors.patch
new file mode 100644
index 000000000000..2cf2a3544980
--- /dev/null
+++ b/pkgs/by-name/el/electron-fiddle/dont-fetch-contributors.patch
@@ -0,0 +1,23 @@
+diff --git a/tools/contributors.ts b/tools/contributors.ts
+index ad085d3..1a30ab4 100644
+--- a/tools/contributors.ts
++++ b/tools/contributors.ts
+@@ -126,6 +126,7 @@ async function fetchDetailsContributors(
+ }
+ 
+ async function fetchContributors() {
++  return []
+   const response = await fetch(CONTRIBUTORS_URL, { headers: HEADERS });
+ 
+   if (!response.ok) {
+@@ -173,10 +174,6 @@ async function fetchAndWriteContributorsFile() {
+ 
+         try {
+           data = await fetchContributors();
+-
+-          if (!data || data.length === 0) {
+-            throw new Error('Contributors array is empty');
+-          }
+         } catch (error) {
+           if (process.env.CI) {
+             throw error;
diff --git a/pkgs/by-name/el/electron-fiddle/package.nix b/pkgs/by-name/el/electron-fiddle/package.nix
index c716e86d7fcb..fc8d78f0f6e8 100644
--- a/pkgs/by-name/el/electron-fiddle/package.nix
+++ b/pkgs/by-name/el/electron-fiddle/package.nix
@@ -27,6 +27,7 @@ let
 
   patches = [
     ./dont-use-initial-releases-json.patch
+    ./dont-fetch-contributors.patch
 
     # zip extraction fails on newer nodejs versions without this fix
     ./bump-yauzl.patch
@@ -66,6 +67,9 @@ let
         --replace-fail 'await this.getElectronZipPath(downloadOpts)' '"electron.zip"'
     '';
 
+    # electron-forge's console output is squeezed into one narrow column if unset
+    env.CI = "1";
+
     yarnBuildScript = "package";
 
     installPhase = ''
@@ -101,6 +105,8 @@ buildFHSEnv {
   inherit pname version;
   runScript = "${lib.getExe electron} ${unwrapped}/lib/electron-fiddle/resources/app.asar";
 
+  passthru = { inherit unwrapped; };
+
   extraInstallCommands = ''
     mkdir -p "$out/share/icons/hicolor/scalable/apps"
     ln -s "${unwrapped}/share/icons/hicolor/scalable/apps/electron-fiddle.svg" "$out/share/icons/hicolor/scalable/apps/"
