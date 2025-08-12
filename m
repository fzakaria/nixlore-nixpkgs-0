From: "Michaili K" <git@michaili.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] libtas: Fix "undefined symbol: SDL_Log" errors
Date: Tue, 12 Aug 2025 15:36:40 +0000
Message-ID: <433123.patch.f76a7e7ed528@nixpkgs.nixlore.dev>
In-Reply-To: <433123@nixpkgs.nixlore.dev>
References: <433123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433123/commits/f76a7e7ed5287b152e6ee77bc4ab020c7cbfb28d
X-GitHub-Login: MichailiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtas/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/li/libtas/package.nix b/pkgs/by-name/li/libtas/package.nix
index de6040ba8a93..4cf7e7943462 100644
--- a/pkgs/by-name/li/libtas/package.nix
+++ b/pkgs/by-name/li/libtas/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchurl,
   autoreconfHook,
   pkg-config,
   SDL2,
@@ -24,6 +25,13 @@ stdenv.mkDerivation (finalAttrs: {
     rev = "v${finalAttrs.version}";
     hash = "sha256-/hyKJ8HGLN7hT+9If/lcp0C7GnhJMRpc7EKDgA1kQcI=";
   };
+  patches = [
+    # Fixes `undefined symbol: SDL_Log` errors
+    (fetchurl {
+      url = "https://github.com/clementgallet/libTAS/commit/779ff0fb0f3accfc62949680d85ecf96b28d18ef.patch";
+      hash = "sha256-xAaTWIXt8FkMu6GE5mBWtLypROFZ1aEqmBTtG+6rTWk=";
+    })
+  ];
 
   nativeBuildInputs = [
     autoreconfHook
