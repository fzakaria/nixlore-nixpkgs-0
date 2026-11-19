From: "MuntasirSZN" <MuntasirSZN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ananicy: remove mkForce requirement in config and cgroup management issue
Date: Thu, 19 Nov 2026 01:52:46 +0000
Message-ID: <586732.rc4623350122@nixpkgs.nixlore.dev>
In-Reply-To: <586732.rc4543354400@nixpkgs.nixlore.dev>
References: <586732@nixpkgs.nixlore.dev> <586732.rc4543354400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586732#discussion_r4623350122
X-GitHub-Login: MuntasirSZN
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

> He means that this should be in the ananicy-cpp binary itself, not here as a fix.

But its a question. (The qn mark). Regardless, I will try patching cpp code, but I DONT think that is the long term fix, because it looks like ananicy-cpp is unmaintained.
