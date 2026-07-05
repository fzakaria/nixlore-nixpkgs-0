From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qui: configure via environment variables
Date: Sun, 05 Jul 2026 05:57:35 +0000
Message-ID: <533995.rc3524389078@nixpkgs.nixlore.dev>
In-Reply-To: <533995.rc3454060621@nixpkgs.nixlore.dev>
References: <533995@nixpkgs.nixlore.dev> <533995.rc3454060621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533995#discussion_r3524389078
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qui.nix b/nixos/modules/services/torrent/qui.nix
> @@ -83,6 +132,18 @@ in
>                default = 7476;
>                description = "The port qui listens on.";
>              };
> +
> +            sessionSecretFile = mkOption {

Agreed on the pros/cons, and I think I also lean towards number 1 as well.

As a middle-path, would it make any sense to run the `LoadCredential` logic over all settings that end in `File`, rather than singling out `sessionSecretFile`? That way all secrets are handled uniformly, and (since the `File` variants are only accessible via env vars) there shouldn't be any breaking changes for users either.
