From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qui: init service
Date: Sun, 21 Dec 2025 15:53:21 +0000
Message-ID: <472934.rc2637914787@nixpkgs.nixlore.dev>
In-Reply-To: <472934.rc2637784544@nixpkgs.nixlore.dev>
References: <472934@nixpkgs.nixlore.dev> <472934.rc2637784544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472934#discussion_r2637914787
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qui.nix b/nixos/modules/services/torrent/qui.nix
> @@ -0,0 +1,121 @@
> [...]
> +        "network-online.target"
> +      ];
> +      wants = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        DynamicUser = true;

Thanks for the quick review, and packaging qui. Just discovered that I forgot to set a default for the settings option. That's fixed now, and also checked with an additional test.

Not completely sure about the interference with external tools. It's possible to set the programs that are allowed to be executed via [`externalProgramAllowlist`](https://github.com/autobrr/qui?tab=readme-ov-file#external-programs). Which is possible via this module. 

The main issue I can think of is that an external programs needs to write files outside of `StateDirectory`, `CacheDirectory`, `LogsDirectory` etc. By setting `ReadWritePaths` it is still possible however. For "normal" usage I don't think this would be an issue.
