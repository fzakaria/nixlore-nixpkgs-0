From: "MithicSpirit" <rpc01234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rxvt-unicode-unwrapped: fix build with gcc16
Date: Mon, 05 Oct 2026 19:18:06 +0000
Message-ID: <570596.patch.c24b614aaea8@nixpkgs.nixlore.dev>
In-Reply-To: <570596@nixpkgs.nixlore.dev>
References: <570596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570596/commits/c24b614aaea84ca565fd581314ff121207f6fdc6
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rx/rxvt-unicode-unwrapped/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/rx/rxvt-unicode-unwrapped/package.nix b/pkgs/by-name/rx/rxvt-unicode-unwrapped/package.nix
index bc9c3faece4f..c324140ab2ed 100644
--- a/pkgs/by-name/rx/rxvt-unicode-unwrapped/package.nix
+++ b/pkgs/by-name/rx/rxvt-unicode-unwrapped/package.nix
@@ -130,6 +130,7 @@ stdenv.mkDerivation {
     "--enable-256-color"
     (lib.enableFeature perlSupport "perl")
     (lib.enableFeature unicode3Support "unicode3")
+    "CXXFLAGS=-std=c++17"
   ]
   ++ lib.optional emojiSupport "--enable-wide-glyphs";
 
