From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] litellm: 1.80.0 -> 1.81.14
Date: Fri, 06 Mar 2026 00:20:10 +0000
Message-ID: <497015.rc2893055574@nixpkgs.nixlore.dev>
In-Reply-To: <497015.patch.b0234de4746c@nixpkgs.nixlore.dev>
References: <497015@nixpkgs.nixlore.dev> <497015.patch.b0234de4746c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497015#discussion_r2893055574
X-GitHub-Login: happysalada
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

You needed to add this because the ui directory didn't auto create on startup otherwise and litellm was failing , is this correct ?
My understanding is that the state directory was directly writable and so if litellm even tried to make the directory then it would work
