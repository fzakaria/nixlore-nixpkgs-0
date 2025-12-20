From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/actual: Fix access denied errors by exposing user, group and dataDir options
Date: Sat, 20 Dec 2025 13:26:20 +0000
Message-ID: <470256.rc2637115672@nixpkgs.nixlore.dev>
In-Reply-To: <470256.patch.3a535dc67f4e@nixpkgs.nixlore.dev>
References: <470256@nixpkgs.nixlore.dev> <470256.patch.3a535dc67f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470256#discussion_r2637115672
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/actual.nix b/nixos/modules/services/web-apps/actual.nix
> @@ -53,12 +72,34 @@ in
> [...]
> +            description = ''
> +              Directory under which Actual runs and saves its data.
> +
> +              Changing this after you already have a working instance may make Actual fail to start, even if you move all files in the data dir. If migration is needed, refer to [this comment](https://github.com/actualbudget/actual/issues/3957#issuecomment-2567076794) for a fix.
> +            '';
> +          };
> +
> +          serverFiles = lib.mkOption {

Is it required that this is a subdirectory of `dataDir`?

If it is, you need to add an assertion that checks that. If it is not, it would need to be added to `ReadWritePaths` separately.
