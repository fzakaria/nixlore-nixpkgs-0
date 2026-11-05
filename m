From: "Arsenii Zorin" <me@wrb.bz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] gradient: switch pnpmDeps to fetcherVersion 5, update hash for pnpm 12.18
Date: Thu, 05 Nov 2026 18:53:20 +0000
Message-ID: <583739.patch.7aaff3bf04a1@nixpkgs.nixlore.dev>
In-Reply-To: <583739@nixpkgs.nixlore.dev>
References: <583739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583739/commits/7aaff3bf04a1368e464a186cbd5aec84b4b92d59
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pnpm 12.15.0 (pnpm/pnpm#17092) changed the store index format, so the
hash fetched with pnpm 12.9 no longer reproduces.

fetcherVersion 4 leaves pnpm's global virtual store (`v11/links`) in the
archived store. pnpm creates it on darwin only, so v4 hashes differ
between platforms. fetcherVersion 5 keeps it out.

Verified on x86_64-linux and aarch64-darwin.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/gr/gradient/frontend.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/gradient/frontend.nix b/pkgs/by-name/gr/gradient/frontend.nix
index cb384ffc72da..3077a0be79e9 100644
--- a/pkgs/by-name/gr/gradient/frontend.nix
+++ b/pkgs/by-name/gr/gradient/frontend.nix
@@ -25,8 +25,8 @@ stdenv.mkDerivation (finalAttrs: {
       sourceRoot
       ;
 
-    fetcherVersion = 4;
-    hash = "sha256-DGMN9LXsEmPoZzw5PsIG+YTkDzlHu76f4bfm4SGeTAw=";
+    fetcherVersion = 5;
+    hash = "sha256-k7Jznv+/p1iGXPcnPvhBYCOZDVBFVVDFP4oD/GgURoY=";
   };
 
   nativeBuildInputs = [
