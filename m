From: "LucaFulchir" <LucaFulchir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: exaile: plugin says "TLS Support is not available"
Date: Wed, 17 Sep 2025 13:18:23 +0000
Message-ID: <442879.c3302981511@nixpkgs.nixlore.dev>
In-Reply-To: <442879@nixpkgs.nixlore.dev>
References: <442879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442879#issuecomment-3302981511
X-GitHub-Login: LucaFulchir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yup, this fixes the wikipedia plugin for me

I'm using sway and home-manager, I'm not sure how my setup is weird.

```diffG
diff --git a/exaile.nix b/exaile.nix
index 76f59a7..8403bcf 100644
--- a/exaile.nix
+++ b/exaile.nix
@@ -9,6 +9,7 @@
   gst_all_1,
   python3,
   gettext,
+  glib-networking,
   adwaita-icon-theme,
   help2man,
   keybinder3,
@@ -107,6 +108,7 @@ stdenv.mkDerivation rec {
   postInstall = ''
     wrapProgram $out/bin/exaile \
       --set PYTHONPATH $PYTHONPATH \
+      --prefix GIO_EXTRA_MODULES : ${glib-networking}/lib/gio/modules \
       --prefix PATH : ${
         lib.makeBinPath ([ python3 ] ++ lib.optionals streamripperSupport [ streamripper ])

```

P.S.: does the 'lyrics mania' plugin work for you? I still get no logs and it just never loads anything
