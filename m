From: "nihaals" <nihaals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rex-terminal, rex-server, rex-terminfo: init
Date: Fri, 04 Dec 2026 10:48:34 +0000
Message-ID: <597185.rc4798775806@nixpkgs.nixlore.dev>
In-Reply-To: <597185.rc4790737302@nixpkgs.nixlore.dev>
References: <597185@nixpkgs.nixlore.dev> <597185.rc4790737302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597185#discussion_r4798775806
X-GitHub-Login: nihaals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rex-server/package.nix b/pkgs/by-name/re/rex-server/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +  nativeBuildInputs = lib.optional isZip unzip ++ lib.optional isLinux patchelf;
> +  # Keep stdenv's generated attributes out of the flat archive's source root
> +  sourceRoot = ".";
> +  preUnpack = ''
> +    mkdir source
> +    cd source
> +  '';
> +

I also added a test to ensure PAM can load by trying to start a login server. Not sure if that's necessary for a nixpkgs package but it was helpful when testing stripping.
