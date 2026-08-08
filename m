From: "LisaScheers" <LisaScheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] freenet-core: init at 0.2.106, nixos/freenet-core: add service
Date: Sat, 08 Aug 2026 13:38:46 +0000
Message-ID: <545814.rc3740771044@nixpkgs.nixlore.dev>
In-Reply-To: <545814.rc3740244687@nixpkgs.nixlore.dev>
References: <545814@nixpkgs.nixlore.dev> <545814.rc3740244687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545814#discussion_r3740771044
X-GitHub-Login: LisaScheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/freenet-core.nix b/nixos/modules/services/networking/freenet-core.nix
> @@ -0,0 +1,180 @@
> [...]
> +
> +  command = [
> +    (lib.getExe cfg.package)
> +    "network"
> +    "--disable-auto-update"
> +    "--config-dir=${configDir}"
> +    "--data-dir=${stateDir}"
> +    "--log-dir=${logDir}"

You are right about the observed behavior: passing `--log-dir` diverts the application logs away from the journal. adfb4cc7a907 removes that argument and `LogsDirectory`, sets `FREENET_LOG_TO_STDERR=1`, and documents `journalctl -u freenet-core`. The VM now requires an `INFO` entry in the unit journal, so this behavior is covered.

Drafted with assistance from an LLM (OpenAI Codex, GPT-5).
