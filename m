From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Mon, 22 Sep 2025 16:01:19 +0000
Message-ID: <444470.rc2369172978@nixpkgs.nixlore.dev>
In-Reply-To: <444470@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2369172978
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/editline/package.nix b/pkgs/by-name/ed/editline/package.nix
> @@ -64,6 +64,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    propagatedBuildInputs = lib.optional enableTermcap ncurses;
>  
> +  makeFlags = lib.optionals stdenv.hostPlatform.isWindows [

Needed for MinGW also? (Or did this not build with MinGW at all?)
