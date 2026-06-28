From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] vlc: set `__structuredAttrs`
Date: Sun, 28 Jun 2026 22:00:00 +0000
Message-ID: <536460.patch.c3b7c6893e18@nixpkgs.nixlore.dev>
In-Reply-To: <536460@nixpkgs.nixlore.dev>
References: <536460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536460/commits/c3b7c6893e18f43f605addeae61e78ac78d67fb2
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vl/vlc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/vl/vlc/package.nix b/pkgs/by-name/vl/vlc/package.nix
index 070f6c31eaac..379e9eb58068 100644
--- a/pkgs/by-name/vl/vlc/package.nix
+++ b/pkgs/by-name/vl/vlc/package.nix
@@ -219,7 +219,9 @@ stdenv.mkDerivation (finalAttrs: {
     ]
   )
   ++ optionals (waylandSupport && withQt5) [ libsForQt5.qtwayland ];
+
   strictDeps = true;
+  __structuredAttrs = true;
 
   env = {
     # vlc searches for c11-gcc, c11, c99-gcc, c99, which don't exist and would be wrong for cross compilation anyway.
