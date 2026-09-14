From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-verify-units-hook: init
Date: Mon, 14 Sep 2026 18:14:52 +0000
Message-ID: <481855.rc4008165253@nixpkgs.nixlore.dev>
In-Reply-To: <481855.patch.8cdd050539f8@nixpkgs.nixlore.dev>
References: <481855@nixpkgs.nixlore.dev> <481855.patch.8cdd050539f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481855#discussion_r4008165253
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/systemd-verify-units-hook/hook.sh b/pkgs/by-name/sy/systemd-verify-units-hook/hook.sh
> @@ -0,0 +1,180 @@
> [...]
> +                --dev /dev
> +                --bind "/nix" "/nix"
> +                --tmpfs "$HOME"
> +                --tmpfs /tmp
> +                --bind /bin /bin
> +                --bind /tmp /run/systemd
> +                --bind "$unit" "$unit"
> +            )

What is `/run/systemd` actually needed for? I wonder if it can be avoided rather than bringing in bubblewrap. Bubblewrap isn't the worst dependency to bring in, but having to do custom sandboxing for this is... kinda gross.
