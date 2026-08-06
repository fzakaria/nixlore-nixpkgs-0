From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chromedriver: reintroduce `x86_64-darwin` to update script
Date: Thu, 06 Aug 2026 22:35:39 +0000
Message-ID: <550022.patch.a76bb41fae12@nixpkgs.nixlore.dev>
In-Reply-To: <550022@nixpkgs.nixlore.dev>
References: <550022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550022/commits/a76bb41fae127ccf1884c45b18fcaaa8969493db
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a partial revert of ec11a3817c69b96f9f7bcfda8545c7117f54e5a2, to
make backports to release-26.05 less annoying again.

The hash_darwin (x86_64-darwin) in the lockfile stays unused on
master/unstable. But I'd rather have this that way than having to
manually backport two chromium stable releases per week by hand.
---
 pkgs/applications/networking/browsers/chromium/info.json  | 1 +
 pkgs/applications/networking/browsers/chromium/update.mjs | 4 ++++
 2 files changed, 5 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/info.json b/pkgs/applications/networking/browsers/chromium/info.json
index 9161f1dc3b6e..a9c668651db4 100644
--- a/pkgs/applications/networking/browsers/chromium/info.json
+++ b/pkgs/applications/networking/browsers/chromium/info.json
@@ -3,6 +3,7 @@
     "version": "151.0.7922.108",
     "chromedriver": {
       "version": "151.0.7922.109",
+      "hash_darwin": "sha256-VzMu90gOs02icI3PgvpNYXeE5c0QjCVB9CpM287roZo=",
       "hash_darwin_aarch64": "sha256-5djEbPAayOVr8hr2VfXvlU4W6F+Kd/wiCt5NvQtgoOY="
     },
     "deps": {
diff --git a/pkgs/applications/networking/browsers/chromium/update.mjs b/pkgs/applications/networking/browsers/chromium/update.mjs
index c3652f161d5e..faf2971cdc7f 100755
--- a/pkgs/applications/networking/browsers/chromium/update.mjs
+++ b/pkgs/applications/networking/browsers/chromium/update.mjs
@@ -170,6 +170,10 @@ async function fetch_chromedriver_binaries(version) {
   const url = (platform) => `https://storage.googleapis.com/chrome-for-testing-public/${version}/${platform}/chromedriver-${platform}.zip`
   return {
     version,
+    // Do not remove x86_64-darwin from the update script/lockfile until 26.05 is EOL, as
+    // chromium bumps (which chromedriver is part of) are annoying to backport otherwise.
+    // See https://github.com/NixOS/nixpkgs/pull/541166#discussion_r3599248819
+    hash_darwin: await prefetch(url('mac-x64')),
     hash_darwin_aarch64: await prefetch(url('mac-arm64')),
   }
 }
