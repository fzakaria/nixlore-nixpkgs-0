From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ananicy: remove mkForce requirement in config and cgroup management issue
Date: Wed, 11 Nov 2026 21:24:44 +0000
Message-ID: <586732.rc4543354400@nixpkgs.nixlore.dev>
In-Reply-To: <586732.patch.9f4265641218@nixpkgs.nixlore.dev>
References: <586732@nixpkgs.nixlore.dev> <586732.patch.9f4265641218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586732#discussion_r4543354400
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ananicy.nix b/nixos/modules/services/misc/ananicy.nix
> @@ -19,6 +19,19 @@ let
> [...]
> +      [ -e "$f" ] || continue
> +      grep_cgroups "$f"
> +    done | ${pkgs.coreutils}/bin/sort -u | while read -r name; do
> +      ${pkgs.coreutils}/bin/rmdir --ignore-fail-on-non-empty "/sys/fs/cgroup/$name" 2>/dev/null || true
> +      ${pkgs.coreutils}/bin/rmdir --ignore-fail-on-non-empty "/sys/fs/cgroup/cpu/$name" 2>/dev/null || true
> +    done
> +    ${pkgs.coreutils}/bin/rmdir --ignore-fail-on-non-empty /sys/fs/cgroup/ananicy_test_cgroup2 2>/dev/null || true
> +  '';

Should this ideally be done by ananicy-cpp itself when it's being stopped?
