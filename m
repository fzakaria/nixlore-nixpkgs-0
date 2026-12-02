From: "rafaelrc7" <contact@rafaelrc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starsector: Update passthru.updateScript
Date: Wed, 02 Dec 2026 20:52:42 +0000
Message-ID: <596801.patch.7a18f4353a46@nixpkgs.nixlore.dev>
In-Reply-To: <596801@nixpkgs.nixlore.dev>
References: <596801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596801/commits/7a18f4353a46bec57cddf283ea2e5bd2fe555907
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the recent past, fractalsoftworks enabled Cloudflare's protection on
their website, making the previous scraping using `curl` to fail. So, I
changed the source of information to the rss feed, that is available
without browser-dependent checks.

The disadvantage is the fact that the feed does not only mention the
latest version, so all mentioned ones must be sorted and the latest one
selected.

For safety, I also manually add the current version to the candidates so
that downgrades do not happen by accident.
---
 pkgs/by-name/st/starsector/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/starsector/package.nix b/pkgs/by-name/st/starsector/package.nix
index 359461306400..64a5f31de5e2 100644
--- a/pkgs/by-name/st/starsector/package.nix
+++ b/pkgs/by-name/st/starsector/package.nix
@@ -95,7 +95,9 @@ stdenv.mkDerivation rec {
     #!/usr/bin/env nix-shell
     #!nix-shell -i bash -p curl gnugrep common-updater-scripts
     set -eou pipefail;
-    version=$(curl -s https://fractalsoftworks.com/preorder/ | grep -oP "https://f005.backblazeb2.com/file/fractalsoftworks/release/starsector_linux-\K.*?(?=\.zip)" | head -1)
+    feed_versions=$(curl -fsSL https://fractalsoftworks.com/feed/ | grep -oP "https://f005.backblazeb2.com/file/fractalsoftworks/release/starsector_linux-\K.*?(?=\.zip)")
+    # Don't downgrade package if current version is for some reason missing from the feed
+    version=$(printf '%s\n' "${version}" "$feed_versions" | sort -V | tail -n 1)
     update-source-version ${pname} "$version" --file=./pkgs/by-name/st/starsector/package.nix
   '';
 
