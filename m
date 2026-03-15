From: "sebastianpetrovski" <sebastianpetrovski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] litellm: 1.80.0 -> 1.81.14
Date: Sun, 15 Mar 2026 00:16:37 +0000
Message-ID: <497015.rc2936027675@nixpkgs.nixlore.dev>
In-Reply-To: <497015.rc2893055574@nixpkgs.nixlore.dev>
References: <497015@nixpkgs.nixlore.dev> <497015.rc2893055574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497015#discussion_r2936027675
X-GitHub-Login: sebastianpetrovski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/litellm.nix b/nixos/modules/services/misc/litellm.nix
> @@ -147,7 +154,10 @@ in
>            ExecStart = "${lib.getExe cfg.package} --host \"${cfg.host}\" --port ${toString cfg.port} --config ${configFile}";
>            EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
>            WorkingDirectory = cfg.stateDir;
> -          StateDirectory = "litellm";
> +          StateDirectory = [
> +            "litellm"
> +            "litellm/ui"

Good shout, and agreed this is cleaner for directory provisioning, so I switched creation of `${cfg.stateDir}/ui` to `systemd.tmpfiles.rules`.

I kept a small `ExecStartPre` permission normalization step because the issue I reproduced was runtime: LiteLLM can rewrite/copy UI assets with read-only modes (`0444`/`0555`), which then breaks later route restructuring.

So this now splits concerns explicitly: tmpfiles for declarative directory creation, and `ExecStartPre` for per-start writability normalization.
