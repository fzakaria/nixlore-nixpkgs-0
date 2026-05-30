From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Sat, 30 May 2026 09:15:27 +0000
Message-ID: <524420.rc3328501098@nixpkgs.nixlore.dev>
In-Reply-To: <524420.patch.d52af4385dd0@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.patch.d52af4385dd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r3328501098
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/pelican-wings/package.nix b/pkgs/by-name/pe/pelican-wings/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    "-w"
> +    "-X github.com/pelican-dev/wings/system.Version=1.0.0-beta24"
> +  ];
> +
> +  meta = {
> +    mainProgram = "wings";
> +    maintainers = [ lib.maintainers.oskardotglobal ];
> +    homepage = "https://github.com/pelican-dev/wings";

In combination with `finalAttrs:` pattern:
```suggestion
    homepage = "https://github.com/pelican-dev/wings";
    changelog = "https://github.com/pelican-dev/wings/releases/tag/${finalAttrs.version}";
```
