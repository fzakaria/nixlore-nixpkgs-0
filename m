From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add upmpdcli (and dependencies)
Date: Sun, 05 Oct 2025 04:24:56 +0000
Message-ID: <438210.rc2404267678@nixpkgs.nixlore.dev>
In-Reply-To: <438210@nixpkgs.nixlore.dev>
References: <438210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438210#discussion_r2404267678
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/upmpdcli.nix b/nixos/modules/services/audio/upmpdcli.nix
> @@ -0,0 +1,88 @@
> [...]
> +    };
> +
> +  };
> +
> +  ###### implementation
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.upmpdcli = {

It seems like `upmpdcli` is already vendoring a service file. Maybe it would be better to add `systemd.packages = [ pkgs.upmpdcli ]` and override the `ExecStart` and any other attributes?
