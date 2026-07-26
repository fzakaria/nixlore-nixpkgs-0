From: "LisaScheers" <LisaScheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] freenet-core: init at 0.2.106, nixos/freenet-core: add service
Date: Sun, 26 Jul 2026 03:37:47 +0000
Message-ID: <545814.rc3651664627@nixpkgs.nixlore.dev>
In-Reply-To: <545814.rc3651591797@nixpkgs.nixlore.dev>
References: <545814@nixpkgs.nixlore.dev> <545814.rc3651591797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545814#discussion_r3651664627
X-GitHub-Login: LisaScheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/freenet-core.nix b/nixos/modules/services/networking/freenet-core.nix
> @@ -0,0 +1,188 @@
> [...]
> +      serviceConfig = {
> +        ExecStart = lib.escapeShellArgs command;
> +        User = cfg.user;
> +        Group = cfg.group;
> +        WorkingDirectory = cfg.dataDir;
> +        Nice = cfg.nice;
> +        UMask = "0077";
> +        Restart = "on-failure";

I added `RestartPreventExitStatus = [ 43 ];`, but intentionally not 42. This unit always passes `--disable-auto-update`, so update-triggered 42 is disabled. More importantly, upstream also deliberately uses 42 for a fatal listener failure; suppressing restart for 42 would leave a failed node down. The upstream generated unit likewise only places 43 in `RestartPreventExitStatus`. I added a source comment documenting this.

Drafted with assistance from an LLM (OpenAI Codex, GPT-5).
