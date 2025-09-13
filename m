From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ncompress: fix build
Date: Sat, 13 Sep 2025 14:42:14 +0000
Message-ID: <442638.patch.ae2c429cfdb7@nixpkgs.nixlore.dev>
In-Reply-To: <442638@nixpkgs.nixlore.dev>
References: <442638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442638/commits/ae2c429cfdb70e33907b636a7bc45ba99a993e5f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/ncompress/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/nc/ncompress/package.nix b/pkgs/by-name/nc/ncompress/package.nix
index 4baac00754ee..b79ea06de5f7 100644
--- a/pkgs/by-name/nc/ncompress/package.nix
+++ b/pkgs/by-name/nc/ncompress/package.nix
@@ -15,6 +15,11 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-Yhs3C5/kR7Ve56E84usYJprxIMAIwXVahLi1N9TIfj0=";
   };
 
+  postPatch = ''
+    substituteInPlace compress.c \
+      --replace-fail "SIG_TYPE	void (*)()" "SIG_TYPE	void (*)(int)"
+  '';
+
   makeFlags = [ "PREFIX=$(out)" ];
   installTargets = "install_core";
 
