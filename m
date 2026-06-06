From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbit-manage: init module
Date: Sat, 06 Jun 2026 20:53:28 +0000
Message-ID: <495731.rc3368218510@nixpkgs.nixlore.dev>
In-Reply-To: <495731.rc3367327366@nixpkgs.nixlore.dev>
References: <495731@nixpkgs.nixlore.dev> <495731.rc3367327366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495731#discussion_r3368218510
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbit-manage.nix b/nixos/modules/services/torrent/qbit-manage.nix
> @@ -0,0 +1,447 @@
> [...]
> +              ++ webServerFlags
> +              ++ commandFlags
> +              ++ cfg.extraArgs;
> +            in
> +            "${lib.getExe cfg.package} ${lib.concatStringsSep " " flags}";
> +
> +          EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
> +

Good idea, I have switched to this method instead, I see no downsides.
