From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-bin: support darwin platforms
Date: Wed, 08 Oct 2025 10:09:54 +0000
Message-ID: <449760.rc2413331423@nixpkgs.nixlore.dev>
In-Reply-To: <449760.patch.c8fc22bc2aca@nixpkgs.nixlore.dev>
References: <449760@nixpkgs.nixlore.dev> <449760.patch.c8fc22bc2aca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449760#discussion_r2413331423
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
> @@ -69,38 +73,55 @@ stdenv.mkDerivation {
> [...]
>    # Thunderbird uses "relrhack" to manually process relocations from a fixed offset
>    patchelfFlags = [ "--no-clobber-old-sections" ];
>  
> -  patchPhase = ''
> +  # don't break code signing
> +  dontFixup = stdenv.hostPlatform.isDarwin;
> +
> +  patchPhase = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''

Just to confirm, is this line (`patchPhase = ...`) required to keep code signing?
