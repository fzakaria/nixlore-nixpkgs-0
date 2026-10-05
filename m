From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/ovn: init module
Date: Mon, 05 Oct 2026 21:25:29 +0000
Message-ID: <566699.rc4188986280@nixpkgs.nixlore.dev>
In-Reply-To: <566699.patch.647b12cb87c7@nixpkgs.nixlore.dev>
References: <566699@nixpkgs.nixlore.dev> <566699.patch.647b12cb87c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566699#discussion_r4188986280
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/ovn.nix b/nixos/modules/virtualisation/ovn.nix
> @@ -0,0 +1,674 @@
> [...]
> +      description = "OVN ${name} database";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network-online.target" ];
> +      wants = [ "network-online.target" ];
> +      path = [ config.virtualisation.vswitch.package ];
> +      serviceConfig = {
> +        Type = "oneshot";
> +        RemainAfterExit = true;

```suggestion
        Type = "forking";
        PIDFile = "${runDir}/ovn${info.shortName}_db.pid";
```

This will allow systemd to better monitor this process for failures.
