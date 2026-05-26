From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matterjs-server: init at 0.7.1, nixos/matterjs-server: init
Date: Tue, 26 May 2026 12:50:54 +0000
Message-ID: <524144.rc3303743037@nixpkgs.nixlore.dev>
In-Reply-To: <524144.rc3303570630@nixpkgs.nixlore.dev>
References: <524144@nixpkgs.nixlore.dev> <524144.rc3303570630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524144#discussion_r3303743037
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/matterjs-server.nix b/nixos/modules/services/home-automation/matterjs-server.nix
> @@ -0,0 +1,127 @@
> [...]
> +        let
> +          bluetoothCaps = [
> +            "CAP_NET_RAW"
> +            "CAP_NET_ADMIN"
> +          ];
> +        in
> +        {
> +          ExecStart = lib.escapeShellArgs (

`escapeSystemdExecArgs` breaks the usage of using systemd placeholders, we use `%S`. It's doing the exact opposite of what we want.
