From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbit-manage: init at 4.6.5
Date: Thu, 18 Dec 2025 08:22:14 +0000
Message-ID: <466747.rc2630055208@nixpkgs.nixlore.dev>
In-Reply-To: <466747.rc2627631317@nixpkgs.nixlore.dev>
References: <466747@nixpkgs.nixlore.dev> <466747.rc2627631317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466747#discussion_r2630055208
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbit_manage.nix b/nixos/modules/services/torrent/qbit_manage.nix
> @@ -0,0 +1,583 @@
> [...]
> +              ++ webServerFlags
> +              ++ commandFlags;
> +            in
> +            "${lib.getExe cfg.package} ${lib.concatStringsSep " " flags}";
> +
> +          EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
> +
> +          # Hardening

Seems like setting DynamicUser implicitly sets some hardening options however I don't think its required here since I've manually set the hardening options.
