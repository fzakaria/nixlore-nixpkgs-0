From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qui: configure via environment variables
Date: Sun, 26 Jul 2026 17:23:45 +0000
Message-ID: <533995.rc3653023127@nixpkgs.nixlore.dev>
In-Reply-To: <533995.rc3652329703@nixpkgs.nixlore.dev>
References: <533995@nixpkgs.nixlore.dev> <533995.rc3652329703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533995#discussion_r3653023127
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qui.nix b/nixos/modules/services/torrent/qui.nix
> @@ -70,7 +108,12 @@ in
> [...]
>          };
>          type = submodule {
> -          freeformType = configFormat.type;
> +          freeformType = attrsOf (oneOf [
> +            bool
> +            int
> +            str
> +            (listOf str)

If I remember correctly, `externalPath` should be a subtype of `str`. So new `File` options should still pass fine, and adding `externalPath` to the list wouldn't do anything.

The main reason to use `externalPath` at all is to constrain the strings allowed in `File` options as a security measure, at least for the secrets we do know about. I don't know of a way to apply that constraint programmatically though. I would bet someone more knowledgeable could hack it together, it just might not be pretty.
