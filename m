From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sentencepiece: mark as broken on Darwin (can remove after 0.2.1 release)
Date: Wed, 03 Dec 2025 00:59:29 +0000
Message-ID: <467335.patch.0daf57837346@nixpkgs.nixlore.dev>
In-Reply-To: <467335@nixpkgs.nixlore.dev>
References: <467335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467335/commits/0daf5783734639a5e350ed2dc7afabca8194561e
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sentencepiece/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/se/sentencepiece/package.nix b/pkgs/by-name/se/sentencepiece/package.nix
index 5963ae9582a9..7ee04afe12c1 100644
--- a/pkgs/by-name/se/sentencepiece/package.nix
+++ b/pkgs/by-name/se/sentencepiece/package.nix
@@ -42,5 +42,8 @@ stdenv.mkDerivation rec {
     license = licenses.asl20;
     platforms = platforms.unix;
     maintainers = with maintainers; [ pashashocky ];
+    # sentencepiece 0.2.1 segfaults on darwin when instantiated
+    # See https://github.com/NixOS/nixpkgs/issues/466092
+    badPlatforms = [ lib.systems.inspect.patterns.isDarwin ];
   };
 }
