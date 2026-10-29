From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rke2: fix import of airgap core image tarballs
Date: Thu, 29 Oct 2026 15:34:43 +0000
Message-ID: <578936.rc4414407700@nixpkgs.nixlore.dev>
In-Reply-To: <578936.patch.b13fe0520b17@nixpkgs.nixlore.dev>
References: <578936@nixpkgs.nixlore.dev> <578936.patch.b13fe0520b17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578936#discussion_r4414407700
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/rke2/builder.nix b/pkgs/applications/networking/cluster/rke2/builder.nix
> @@ -57,6 +57,17 @@ buildGoModule (finalAttrs: {
> [...]
> +    dontFixup = false;
> +    fixupPhase = ''
> +      runHook preFixup
> +
> +      patch --directory $out/github.com/rancher/wharfie -p1 < ${./find-image-follow-symlinks.patch}
> +
> +      runHook postFixup
> +    '';

Nitpick, but AFAIK if there's a pending upstream PR patches are usually `fetchpatch2`'d rather than being included as a file
