From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/vscode: add policy config option
Date: Mon, 05 Jan 2026 11:32:43 +0000
Message-ID: <474330.rc2661192582@nixpkgs.nixlore.dev>
In-Reply-To: <474330.patch.981028f29a50@nixpkgs.nixlore.dev>
References: <474330@nixpkgs.nixlore.dev> <474330.patch.981028f29a50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474330#discussion_r2661192582
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/vscode.nix b/nixos/modules/programs/vscode.nix
> @@ -65,7 +66,7 @@ in
>      ];
>  
>      environment.etc."vscode/policy.json" = lib.mkIf (cfg.policies != { }) {
> -      text = builtins.toJSON cfg.policies;
> +      text = json.generate "policy.json" cfg.policies;

Maybe `format.generate` ? (Answering from my phone so I couldn't test it)
