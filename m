From: "BeLeap" <beleap@beleap.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] joplin-desktop: remove obsolete postFetch workaround
Date: Mon, 19 Oct 2026 19:33:25 +0000
Message-ID: <576082.patch.99aaeb4332e6@nixpkgs.nixlore.dev>
In-Reply-To: <576082@nixpkgs.nixlore.dev>
References: <576082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576082/commits/99aaeb4332e6e3e3c3724b4d262c08789b1b5738
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream Yarn lockfile no longer needs the metadata version workaround.

Assisted-by: pi 0.85.1 (openai-codex model)
(cherry picked from commit 3767c91f9a81640ed626d20719f4f174c7bb251c)
---
 pkgs/by-name/jo/joplin-desktop/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/jo/joplin-desktop/package.nix b/pkgs/by-name/jo/joplin-desktop/package.nix
index b003c063c6b2..2e016c1a4083 100644
--- a/pkgs/by-name/jo/joplin-desktop/package.nix
+++ b/pkgs/by-name/jo/joplin-desktop/package.nix
@@ -44,10 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
     postFetch = ''
       # there's a file with a weird name that causes a hash mismatch on darwin
       rm $out/packages/app-cli/tests/support/photo*
-
-      # Remove after upstream updates to Yarn 4.14
-      # https://github.com/laurent22/joplin/blob/dev/package.json#L103
-      sed -i '/__metadata/{n;s/version: 8$/version: 9/;}' $out/yarn.lock
     '';
     inherit (releaseData) hash;
   };
