From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Mon, 22 Sep 2025 16:31:30 +0000
Message-ID: <444470.rc2369310983@nixpkgs.nixlore.dev>
In-Reply-To: <444470.rc2369172978@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.rc2369172978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2369310983
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/editline/package.nix b/pkgs/by-name/ed/editline/package.nix
> @@ -64,6 +64,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    propagatedBuildInputs = lib.optional enableTermcap ncurses;
>  
> +  makeFlags = lib.optionals stdenv.hostPlatform.isWindows [

It doesn't build, and I haven't been able to easily get it working.  I borrowed this from `sword`, which uses it on `isWindows`.

I _think_ this is a requirement whenever building windows DLLs, and there's nothing forcing it to build static on mingw that I can see.
