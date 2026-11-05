From: "Arsenii Zorin" <me@wrb.bz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] grimmory: switch pnpmDeps to fetcherVersion 5, update hash for pnpm 12.18
Date: Thu, 05 Nov 2026 18:53:21 +0000
Message-ID: <583739.patch.e82ea18e50d1@nixpkgs.nixlore.dev>
In-Reply-To: <583739@nixpkgs.nixlore.dev>
References: <583739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583739/commits/e82ea18e50d18dfa47d6c2cc50a765c5473c8e3e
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
 pkgs/by-name/gr/grimmory/frontend.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grimmory/frontend.nix b/pkgs/by-name/gr/grimmory/frontend.nix
index 7e9c8e0c6a2b..2eede48149b8 100644
--- a/pkgs/by-name/gr/grimmory/frontend.nix
+++ b/pkgs/by-name/gr/grimmory/frontend.nix
@@ -23,8 +23,8 @@ stdenv.mkDerivation (finalAttrs: {
       pnpmWorkspaces
       ;
     inherit pnpm;
-    fetcherVersion = 4;
-    hash = "sha256-wOldjA3z+KknkGjLJKz4J0ddWnP3DN/x6jSVuKgI35I=";
+    fetcherVersion = 5;
+    hash = "sha256-SOTjVjp7VtjI7IEiPbMft46PpXqulavEe7oNmUZwrvs=";
   };
 
   nativeBuildInputs = [
