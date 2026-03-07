From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] fetchtorrent: use a random name for downloadedDirectory
Date: Sat, 07 Mar 2026 00:10:58 +0000
Message-ID: <497402.patch.48e760239859@nixpkgs.nixlore.dev>
In-Reply-To: <497402@nixpkgs.nixlore.dev>
References: <497402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497402/commits/48e760239859a230a3d8e50f203acc7db7575bd8
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generate a random name for `downloadDirectory` in case the torrent
contains a directory called `downloadDirectory`. This is unlikely to
happen in practice, but we might as well play it safe.
---
 pkgs/build-support/fetchtorrent/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/fetchtorrent/default.nix b/pkgs/build-support/fetchtorrent/default.nix
index 5eb6aa5f7241..4dc41b0edcd8 100644
--- a/pkgs/build-support/fetchtorrent/default.nix
+++ b/pkgs/build-support/fetchtorrent/default.nix
@@ -116,8 +116,8 @@ runCommand name
     if (backend == "transmission") then
       ''
         export HOME=$TMP
-        export downloadedDirectory=$out/downloadedDirectory
-        mkdir -p $downloadedDirectory
+        mkdir -p $out
+        export downloadedDirectory=$(mktemp -d $out/downloadedDirectory.XXXXXXXXXX)
         mkdir -p $HOME/.config/transmission
         cp ${jsonConfig} $HOME/.config/transmission/settings.json
         port="$(shuf -n 1 -i 49152-65535)"
@@ -139,8 +139,8 @@ runCommand name
         export HOME=$TMP
       ''
       + lib.optionalString flatten' ''
-        downloadedDirectory=$out/downloadedDirectory
-        mkdir -p $downloadedDirectory
+        mkdir -p $out
+        downloadedDirectory=$(mktemp -d $out/downloadedDirectory.XXXXXXXXXX)
       ''
       + lib.optionalString (!flatten') ''
         downloadedDirectory=$out
