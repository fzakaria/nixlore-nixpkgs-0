From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] startup-disk: init at 0.1.5
Date: Sun, 07 Dec 2025 09:36:10 +0000
Message-ID: <468068.rc2596190622@nixpkgs.nixlore.dev>
In-Reply-To: <468068.patch.dd555f5554ee@nixpkgs.nixlore.dev>
References: <468068@nixpkgs.nixlore.dev> <468068.patch.dd555f5554ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468068#discussion_r2596190622
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/startup-disk/package.nix b/pkgs/by-name/st/startup-disk/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  buildInputs = [
> +    gtk4
> +    libadwaita
> +  ];
> +
> +  postPatch = ''
> +    # Fix sudo crate's hardcoded /usr/bin/sudo
> +    substituteInPlace ${"$"}{cargoDepsCopy}/sudo-0.6.0/src/lib.rs \

```suggestion
    substituteInPlace $cargoDepsCopy/sudo-0.6.0/src/lib.rs \
```

Yeah there's no need to complicate this
