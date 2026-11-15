From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pihole-ftl: fix systemd.enableStrictShellChecks, fix block list setup, fix /api/padd?full=true endpoint returning an error
Date: Sun, 15 Nov 2026 21:01:51 +0000
Message-ID: <518878.rc4580224644@nixpkgs.nixlore.dev>
In-Reply-To: <518878.rc4578547932@nixpkgs.nixlore.dev>
References: <518878@nixpkgs.nixlore.dev> <518878.rc4578547932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518878#discussion_r4580224644
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
> @@ -491,11 +491,18 @@ in
> [...]
> +        source = settingsFile;
> +        user = cfg.user;
> +        group = cfg.group;
> +        mode = "400";
> +      };
> +
> +      "pihole/versions".text = ''
> +        CORE_VERSION=${cfg.piholePackage.src.src.tag}

The cause is that I fixed the update script https://github.com/NixOS/nixpkgs/pull/587199/files#diff-6e8c0cf99ebcd6bbf7be4d24487eff5e31c7a9c5da0f713cf2d9bf66f8f7b7faR265

I probably fixed it after I tested the update initially, so it slipped through.
