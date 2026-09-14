From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-verify-units-hook: init
Date: Mon, 14 Sep 2026 19:11:29 +0000
Message-ID: <481855.rc4008630590@nixpkgs.nixlore.dev>
In-Reply-To: <481855.rc4008165253@nixpkgs.nixlore.dev>
References: <481855@nixpkgs.nixlore.dev> <481855.rc4008165253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481855#discussion_r4008630590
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

Yea, I'm *guessing* there's just some function `systemd-analyze verify` is calling to do some generic thing, and that generic function is trying to create this directory and erroring, when really it should just be ignoring that error in this case. Seems like an upstream bug IMO. You'll need to look into what upstream is actually doing wrong here to say for certain though.
