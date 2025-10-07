From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brlaser: add patch for cmake minimum version
Date: Tue, 07 Oct 2025 14:46:10 +0000
Message-ID: <448946.rc2410901844@nixpkgs.nixlore.dev>
In-Reply-To: <448946.patch.c9c2a2f91687@nixpkgs.nixlore.dev>
References: <448946@nixpkgs.nixlore.dev> <448946.patch.c9c2a2f91687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448946#discussion_r2410901844
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brlaser/package.nix b/pkgs/by-name/br/brlaser/package.nix
> @@ -18,6 +19,14 @@ stdenv.mkDerivation rec {
>      hash = "sha256-a+TjLmjqBz0b7v6kW1uxh4BGzrYOQ8aMdVo4orZeMT4=";
>    };
>  
> +  patches = [

There is no need for `patches` here as you can just override the variable as the error suggests:

```diff
diff --git a/pkgs/by-name/br/brlaser/package.nix b/pkgs/by-name/br/brlaser/package.nix
index 2cc36dd9d4ed..ceabcc664bdf 100644
--- a/pkgs/by-name/br/brlaser/package.nix
+++ b/pkgs/by-name/br/brlaser/package.nix
@@ -31,6 +31,7 @@ stdenv.mkDerivation rec {
   cmakeFlags = [
     "-DCUPS_SERVER_BIN=lib/cups"
     "-DCUPS_DATA_DIR=share/cups"
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
   ];
 
   meta = {
```
