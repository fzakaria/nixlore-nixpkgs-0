From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager-ssh: init at 1.4.2
Date: Fri, 28 Nov 2025 03:56:34 +0000
Message-ID: <465634.rc2570398042@nixpkgs.nixlore.dev>
In-Reply-To: <465634.rc2569870034@nixpkgs.nixlore.dev>
References: <465634@nixpkgs.nixlore.dev> <465634.rc2569870034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465634#discussion_r2570398042
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/networkmanager-ssh/package.nix b/pkgs/by-name/ne/networkmanager-ssh/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    gtk4
> +  ];
> +
> +  buildInputs = [
> +    networkmanager
> +    glib
> +    gtk3
> +    gtk4

It checks both gtk3 and gtk4. https://github.com/danfruehauf/NetworkManager-ssh/blob/96e6205bbcd66fcc5ef8d0b4717627fac37ffd53/configure.ac#L77

Looks like gtk3 functions are used https://github.com/danfruehauf/NetworkManager-ssh/blob/96e6205bbcd66fcc5ef8d0b4717627fac37ffd53/properties/nm-ssh-editor-plugin.c#L598

I'm thinking of maybe disabling gtk4 temporarily, but what functionality will we lose?
