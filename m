From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] dupd: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:20:41 +0000
Message-ID: <600698.patch.2533e3bbb0f9@nixpkgs.nixlore.dev>
In-Reply-To: <600698@nixpkgs.nixlore.dev>
References: <600698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600698/commits/2533e3bbb0f9467f3b98facb5bd38af5396a7b17
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dupd/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/du/dupd/package.nix b/pkgs/by-name/du/dupd/package.nix
index f70593f8ea51..60049dd66e5f 100644
--- a/pkgs/by-name/du/dupd/package.nix
+++ b/pkgs/by-name/du/dupd/package.nix
@@ -40,11 +40,18 @@ stdenv.mkDerivation (finalAttrs: {
     sqlite
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     perl
     which
   ];
 
+  nativeCheckInputs = [
+    sqlite # sqlite3 in tests/test.56
+  ];
+
   makeFlags = [
     "INSTALL_PREFIX=$(out)"
   ];
