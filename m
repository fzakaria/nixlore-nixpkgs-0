From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/calibre-server: fix service argument escaping
Date: Wed, 11 Mar 2026 22:14:34 +0000
Message-ID: <498278.rc2921277217@nixpkgs.nixlore.dev>
In-Reply-To: <498278.rc2915760413@nixpkgs.nixlore.dev>
References: <498278@nixpkgs.nixlore.dev> <498278.rc2915760413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498278#discussion_r2921277217
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/calibre-server.nix b/nixos/modules/services/misc/calibre-server.nix
> @@ -150,7 +148,9 @@ in
> [...]
>          Restart = "always";
> -        ExecStart = "${cfg.package}/bin/calibre-server ${lib.concatStringsSep " " cfg.libraries} ${execFlags}";
> +        ExecStart = utils.escapeSystemdExecArgs (
> +          [ "${cfg.package}/bin/calibre-server" ] ++ execFlags ++ [ "--" ] ++ cfg.libraries
> +        );
>        };
>  
>      };

- I needed to ass `utils.escapeSystemdExecArgs` a list of strings instead or a pre-concatenated strings.
- I took the opportunity to add "--" between the flags and the libraries (moving the flags first) in case any of the library paths started with "-" (which _shouldn't_ be possible, but I like being safe when it comes to paths).
