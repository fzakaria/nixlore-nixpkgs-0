From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] netbox_4_4: init at 4.4.2
Date: Wed, 08 Oct 2025 12:12:30 +0000
Message-ID: <440403.rc2413652671@nixpkgs.nixlore.dev>
In-Reply-To: <440403.patch.5518f1e35f24@nixpkgs.nixlore.dev>
References: <440403@nixpkgs.nixlore.dev> <440403.patch.5518f1e35f24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440403#discussion_r2413652671
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netbox_4_4/package.nix b/pkgs/by-name/ne/netbox_4_4/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +  patches = [
> +    ./custom-static-root.patch
> +  ];
> +
> +  dependencies =
> +    (
> +      with py.pkgs;
> +      [

It's missing `sorl-thumbnail` and `colorama`, both added in 4.4.0. Without those, the `netbox_4_4` test fails for me.
