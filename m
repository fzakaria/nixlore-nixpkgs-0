From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] jpm: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:20:43 +0000
Message-ID: <600698.patch.b6529a6e4065@nixpkgs.nixlore.dev>
In-Reply-To: <600698@nixpkgs.nixlore.dev>
References: <600698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600698/commits/b6529a6e40652c8bea20c5f70b47feb02f824a04
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jp/jpm/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/jp/jpm/package.nix b/pkgs/by-name/jp/jpm/package.nix
index b28da4b06710..01b9a5a9974a 100644
--- a/pkgs/by-name/jp/jpm/package.nix
+++ b/pkgs/by-name/jp/jpm/package.nix
@@ -36,6 +36,11 @@ stdenv.mkDerivation rec {
 
   dontConfigure = true;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ janet ];
+
   buildInputs = [ janet ];
 
   dontBuild = true;
