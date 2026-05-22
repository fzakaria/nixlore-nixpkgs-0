From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] switch-to-configuration-ng: harden user-unit migration second pass
Date: Fri, 22 May 2026 16:22:52 +0000
Message-ID: <517768.rc3289783908@nixpkgs.nixlore.dev>
In-Reply-To: <517768.patch.663a59e0b6d7@nixpkgs.nixlore.dev>
References: <517768@nixpkgs.nixlore.dev> <517768.patch.663a59e0b6d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517768#discussion_r3289783908
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
> @@ -322,6 +322,7 @@ in
>          description = "Run user-specific NixOS activation";
>          script = config.system.userActivationScripts.script;
>          unitConfig.ConditionUser = "!@system";
> +        unitConfig.DefaultDependencies = false;

I don't understand this. How does this prevent "being restarted twice"?
