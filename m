From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/28] ncurses: keep loader updates within owned outputs
Date: Fri, 24 Jul 2026 02:02:37 +0000
Message-ID: <545092.patch.60ada306f581@nixpkgs.nixlore.dev>
In-Reply-To: <545092@nixpkgs.nixlore.dev>
References: <545092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545092/commits/60ada306f5812dd5da13369364ef220a22ad3a22
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable ncurses loader-cache updates during installation.

Assisted-by: Codex
---
 pkgs/development/libraries/ncurses/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
index e573806e8d2a..4d48910f6198 100644
--- a/pkgs/development/libraries/ncurses/default.nix
+++ b/pkgs/development/libraries/ncurses/default.nix
@@ -63,6 +63,9 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-manpage-format=normal"
     "--disable-stripping"
     "--with-versioned-syms"
+    # Installation must not update the system linker cache.
+    "LDCONFIG=:"
+    "ac_cv_path_LDCONFIG=:"
   ]
   ++ lib.optional (!finalAttrs.separateDebugInfo) "--without-debug"
   ++ lib.optional (unicodeSupport && abiVersion == "5") "--enable-widec"
