From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cosmic: migrate from gnome-keyring to oo7
Date: Fri, 10 Jul 2026 16:00:57 +0000
Message-ID: <539810.rc3560286103@nixpkgs.nixlore.dev>
In-Reply-To: <539810.rc3548907877@nixpkgs.nixlore.dev>
References: <539810@nixpkgs.nixlore.dev> <539810.rc3548907877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539810#discussion_r3560286103
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/oo7.nix b/nixos/modules/services/desktops/oo7.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +    security.pam.services.login.oo7.enable = true;
> +
> +    security.wrappers.oo7-daemon = {
> +      owner = "root";
> +      group = "root";
> +      capabilities = "cap_ipc_lock=ep";
> +      source = "${pkgs.oo7-server}/libexec/oo7-daemon";

Actually it seems like every file is poiting to `share/systemd/user/oo7-daemon.service`, so it probably only needs one subsitution
