From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ruby/gem-config: add prawn-gmagick
Date: Wed, 20 May 2026 21:59:20 +0000
Message-ID: <522397.patch.91745d869ef4@nixpkgs.nixlore.dev>
In-Reply-To: <522397@nixpkgs.nixlore.dev>
References: <522397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522397/commits/91745d869ef4a3ce50027e712deeb1173b4376f7
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

prawn-gmagick is a Prawn extension that uses GraphicsMagick to embed image
formats Prawn's built-in code does not understand (notably WebP). The gem
ships a C extension that links against libGraphicsMagick via pkg-config, so
graphicsmagick and pkg-config must be in scope at build time.
---
 pkgs/development/ruby-modules/gem-config/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 3cf941cdca06..5f39b10a5f47 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -892,6 +892,11 @@ in
     buildFlags = [ "--without-imlib2-config" ];
   };
 
+  prawn-gmagick = attrs: {
+    buildInputs = [ graphicsmagick ];
+    nativeBuildInputs = [ pkg-config ];
+  };
+
   psych = attrs: {
     buildInputs = [ libyaml ];
   };
