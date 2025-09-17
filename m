From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Add package version tests to integration tests
Date: Wed, 17 Sep 2025 09:34:14 +0000
Message-ID: <443216.rc2354909260@nixpkgs.nixlore.dev>
In-Reply-To: <443216.patch.2b80bf0b34a2@nixpkgs.nixlore.dev>
References: <443216@nixpkgs.nixlore.dev> <443216.patch.2b80bf0b34a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443216#discussion_r2354909260
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd.nix b/nixos/tests/systemd.nix
> @@ -108,6 +108,14 @@
>        # Will not succeed unless ConditionFirstBoot=yes
>        machine.wait_for_unit("first-boot-complete.target")
>  
> +      machine.wait_until_succeeds(
> +        "journalctl --system | grep 'systemd ${pkgs.systemd.version} running'"

```suggestion
        "journalctl --system --grep 'systemd ${lib.escapeRegex pkgs.systemd.version} running'"
```
