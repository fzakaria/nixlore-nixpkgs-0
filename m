From: "74k1" <74k1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/open-webui: try to fix the database readonly issue
Date: Wed, 06 Aug 2025 09:13:40 +0000
Message-ID: <431395.rc2256508072@nixpkgs.nixlore.dev>
In-Reply-To: <431395.patch.af749a3a10ae@nixpkgs.nixlore.dev>
References: <431395@nixpkgs.nixlore.dev> <431395.patch.af749a3a10ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431395#discussion_r2256508072
X-GitHub-Login: 74k1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/open-webui.nix b/nixos/modules/services/misc/open-webui.nix
> @@ -89,10 +89,10 @@ in
> [...]
> -        STATIC_DIR = ".";
> -        DATA_DIR = ".";
> -        HF_HOME = ".";
> -        SENTENCE_TRANSFORMERS_HOME = ".";
> +        STATIC_DIR = "${cfg.statedir}/static";
> +        DATA_DIR = "${cfg.statedir}/data";
> +        HF_HOME = "${cfg.statedir}/hf_home";
> +        SENTENCE_TRANSFORMERS_HOME = "${cfg.statedir}/transformers_home";

I'm guessing you meant to write `stateDir`?

```suggestion
        STATIC_DIR = "${cfg.stateDir}/static";
        DATA_DIR = "${cfg.stateDir}/data";
        HF_HOME = "${cfg.stateDir}/hf_home";
        SENTENCE_TRANSFORMERS_HOME = "${cfg.stateDir}/transformers_home";
```
