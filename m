From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spawn_fcgi: 1.6.4 -> 1.6.6
Date: Wed, 10 Sep 2025 21:17:24 +0000
Message-ID: <441884.c3276580158@nixpkgs.nixlore.dev>
In-Reply-To: <441884@nixpkgs.nixlore.dev>
References: <441884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441884#issuecomment-3276580158
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient does not currently build on Darwin, but this fixes it:

```patch
diff --git a/pkgs/by-name/sp/spawn_fcgi/package.nix b/pkgs/by-name/sp/spawn_fcgi/package.nix
index 54fe5dc8a3f3..c20d8f39db53 100644
--- a/pkgs/by-name/sp/spawn_fcgi/package.nix
+++ b/pkgs/by-name/sp/spawn_fcgi/package.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
   ];
 
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Wno-implicit-function-declaration";
+
   meta = with lib; {
     homepage = "https://redmine.lighttpd.net/projects/spawn-fcgi";
     description = "Provides an interface to external programs that support the FastCGI interface";

```

Even better, I think setting C90 as language standard would probably be more appropriate.
