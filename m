From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/actual: Fix access denied errors by exposing user, group and dataDir options
Date: Sat, 20 Dec 2025 13:26:43 +0000
Message-ID: <470256.rc2637115877@nixpkgs.nixlore.dev>
In-Reply-To: <470256.patch.3a535dc67f4e@nixpkgs.nixlore.dev>
References: <470256@nixpkgs.nixlore.dev> <470256.patch.3a535dc67f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470256#discussion_r2637115877
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/actual.nix b/nixos/modules/services/web-apps/actual.nix
> @@ -53,12 +72,34 @@ in
> [...]
> +            default = "${cfg.settings.dataDir}/server-files";
> +            defaultText = "\${cfg.settings.dataDir}/server-files";
> +            description = ''
> +              The server will put an account.sqlite file in this directory, which will contain the (hashed) server password, a list of all the budget files the server knows about, and the active session token (along with anything else the server may want to store in the future).
> +            '';
> +          };
> +
> +          userFiles = lib.mkOption {

Same thing here as with serverFiles, needs an assertion or entry in `ReadWritePaths`.
