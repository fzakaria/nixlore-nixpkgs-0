From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gerrit: Allow configuring custom service directories
Date: Sun, 05 Oct 2025 15:27:23 +0000
Message-ID: <448879.rc2404535118@nixpkgs.nixlore.dev>
In-Reply-To: <448879.patch.3f13c7f56416@nixpkgs.nixlore.dev>
References: <448879@nixpkgs.nixlore.dev> <448879.patch.3f13c7f56416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448879#discussion_r2404535118
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gerrit.nix b/nixos/modules/services/web-apps/gerrit.nix
> @@ -224,11 +236,11 @@ in
>          LimitNOFILE = 4096;
>          StandardInput = "socket";
>          StandardOutput = "journal";
> -        StateDirectory = "gerrit";
> +        StateDirectory = lib.mkIf (cfg.stateDir == "/var/lib/gerrit") "gerrit";

Maybe it would be easier to just bindmount the directories specified in the options over the equivalent systemd dirs? Something like

```nix
        BindPaths = lib.optionals (cfg.stateDir != "/var/lib/gerrit") [ "${cfg.stateDir}:/var/lib/gerrit" ]
        ++ lib.optionals (cfg.cacheDir != "/var/cache/gerrit") [ "${cfg.cacheDir}:/var/cache/gerrit" ];
```

And then the rest of the service can just assume those dirs to always be in their expected location?
