From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dispatcharr: init at 0.28.2
Date: Sat, 08 Aug 2026 18:06:35 +0000
Message-ID: <548530.rc3741271536@nixpkgs.nixlore.dev>
In-Reply-To: <548530.patch.9e7704c023fe@nixpkgs.nixlore.dev>
References: <548530@nixpkgs.nixlore.dev> <548530.patch.9e7704c023fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548530#discussion_r3741271536
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dispatcharr.nix b/nixos/modules/services/web-apps/dispatcharr.nix
> @@ -0,0 +1,276 @@
> [...]
> +
> +    systemd.tmpfiles.settings."10-dispatcharr".${cfg.dataDir} = {
> +      d = {
> +        user = "dispatcharr";
> +        group = "dispatcharr";
> +        mode = "0750";
> +      };
> +    };

If `cfg.dataDir` is the default (`/var/lib/dispatcharr`), systemd will already create the directory for us.
If not, it is not out responsibility to ensure it exists, so we should remove this.
