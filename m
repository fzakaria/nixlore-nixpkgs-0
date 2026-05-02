From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lasuite-docs: admin improvements
Date: Sat, 02 May 2026 08:07:50 +0000
Message-ID: <482329.rc3176370207@nixpkgs.nixlore.dev>
In-Reply-To: <482329.rc3173356268@nixpkgs.nixlore.dev>
References: <482329@nixpkgs.nixlore.dev> <482329.rc3173356268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482329#discussion_r3176370207
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
> @@ -76,6 +76,16 @@ let
>      SystemCallArchitectures = "native";
>      UMask = "0077";
>    };
> +
> +  # Convert environment variables to be used as systemd-run arguments
> +  envArgs = lib.concatStringsSep " " (
> +    lib.mapAttrsToList (name: value: "-E \"${name}=${value}\"") pythonEnvironment
> +  );

What about quoting the entire `${name}=${value}` thing? It's a single argument passed on the shell after all?
