From: "Tobias M" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sharkey: Set nix-update-script
Date: Sat, 06 Sep 2025 20:23:28 +0000
Message-ID: <440764.patch.e0830a25406e@nixpkgs.nixlore.dev>
In-Reply-To: <440764@nixpkgs.nixlore.dev>
References: <440764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440764/commits/e0830a25406e5dd7f7bc64af1ee7ee295be88ede
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-update can handle pnpm updates. Tested locally for the update from
2025.4.3 to 2025.4.4.
---
 pkgs/by-name/sh/sharkey/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sh/sharkey/package.nix b/pkgs/by-name/sh/sharkey/package.nix
index 33b3087d9d08..f2aed7b9541d 100644
--- a/pkgs/by-name/sh/sharkey/package.nix
+++ b/pkgs/by-name/sh/sharkey/package.nix
@@ -9,6 +9,7 @@
   ffmpeg-headless,
   jemalloc,
   makeWrapper,
+  nix-update-script,
   nodejs,
   pango,
   pixman,
@@ -154,6 +155,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests.sharkey = nixosTests.sharkey;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Sharkish microblogging platform";
     homepage = "https://joinsharkey.org";
