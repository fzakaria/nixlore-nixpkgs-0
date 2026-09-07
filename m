From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] crosswords: don't build in development mode
Date: Mon, 07 Sep 2026 12:47:27 +0000
Message-ID: <560880.patch.f0a13c73a665@nixpkgs.nixlore.dev>
In-Reply-To: <560880@nixpkgs.nixlore.dev>
References: <560880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560880/commits/f0a13c73a66586aab84140503de00aa9911a0895
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The development assets will be used otherwise.
---
 pkgs/by-name/cr/crosswords/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/cr/crosswords/package.nix b/pkgs/by-name/cr/crosswords/package.nix
index a0f1538a6ac6..42524c470287 100644
--- a/pkgs/by-name/cr/crosswords/package.nix
+++ b/pkgs/by-name/cr/crosswords/package.nix
@@ -45,6 +45,10 @@ stdenv.mkDerivation (finalAttrs: {
     libipuz
   ];
 
+  mesonFlags = [
+    (lib.mesonBool "development" false)
+  ];
+
   postInstall = ''
     substituteInPlace $out/share/thumbnailers/crosswords.thumbnailer \
       --replace-fail "TryExec=crosswords-thumbnailer" "TryExec=$out/bin/crosswords-thumbnailer" \
