From: "PigeonF" <PigeonF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-wide: make sudo wrappers compatible with nspawn containers
Date: Sat, 18 Apr 2026 09:04:38 +0000
Message-ID: <501951.rc3104908985@nixpkgs.nixlore.dev>
In-Reply-To: <501951.patch.710e212f52e0@nixpkgs.nixlore.dev>
References: <501951@nixpkgs.nixlore.dev> <501951.patch.710e212f52e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501951#discussion_r3104908985
X-GitHub-Login: PigeonF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
> @@ -547,7 +547,9 @@ in
>            mv $out/bin/mailman $out/bin/.mailman-wrapped
>            echo '#!${pkgs.runtimeShell}
>            sudo=exec
> -          if [[ "$USER" != mailman ]]; then
> +          if [[ "''${USER:-root}" == 'root' ]]; then
> +            sudo='exec runuser -u mailman --'
> +          elif [[ "$USER" != "mediagoblin" ]]; then

This should be `mailman` I think?
