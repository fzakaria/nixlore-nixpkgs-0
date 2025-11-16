From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thumbor: init at 7.7.7
Date: Sun, 16 Nov 2025 19:08:38 +0000
Message-ID: <442841.rc2532168090@nixpkgs.nixlore.dev>
In-Reply-To: <442841.rc2532165108@nixpkgs.nixlore.dev>
References: <442841@nixpkgs.nixlore.dev> <442841.rc2532165108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442841#discussion_r2532168090
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/thumbor.nix b/nixos/modules/services/web-apps/thumbor.nix
> @@ -0,0 +1,169 @@
> [...]
> +            processes = cfg.processes;
> +          };
> +        in
> +        {
> +          ExecStart = ''${lib.getExe cfg.package} --use-environment 1 ${startOptions}'';
> +          EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
> +          User = "thumbor";
> +          Group = "thumbor";

Note that if you implement the bash wrapper I commented about, I think you'll need to use the unwrapped version in the systemd unit and provide the extra deps through `systemd.services.thumbor.path` or something instead, since I don't think fd 3 propagates through the bash wrapper correctly.
