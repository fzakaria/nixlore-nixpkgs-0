From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/check-target-branch-policy: add exemption for kernel config
Date: Sun, 11 Oct 2026 00:48:48 +0000
Message-ID: <572634.rc4239764110@nixpkgs.nixlore.dev>
In-Reply-To: <572634.patch.c611bb7bac25@nixpkgs.nixlore.dev>
References: <572634@nixpkgs.nixlore.dev> <572634.patch.c611bb7bac25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572634#discussion_r4239764110
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/check-target-branch-policy.test.ts b/ci/github-script/check-target-branch-policy.test.ts
> @@ -184,6 +184,24 @@ const cases: Array<{
> [...]
> +    name: 'kernel common-config exemption suppresses a definite mass rebuild',
> +    facts: {
> +      base: 'staging-nixos',
> +      maxRebuildCount: 1000,
> +      onlyChangedFile: 'pkgs/os-specific/linux/kernel/common-config.nix',
> +    },
> +    expected: 'dismiss',
> +  },

We don't want to allow these to go to master/release-xx.xx, right?

```suggestion
  {
    name: 'kernel common-config exemption suppresses a possible mass rebuild on staging-nixos',
    facts: {
      base: 'staging-nixos',
      maxRebuildCount: 999,
      onlyChangedFile: 'pkgs/os-specific/linux/kernel/common-config.nix',
    },
    expected: 'dismiss',
  },
  {
    name: 'kernel common-config exemption suppresses a definite mass rebuild on staging-nixos',
    facts: {
      base: 'staging-nixos',
      maxRebuildCount: 1000,
      onlyChangedFile: 'pkgs/os-specific/linux/kernel/common-config.nix',
    },
    expected: 'dismiss',
  },
  {
    name: 'kernel common-config exemption doesn\'t suppress a possible mass rebuild on release branch',
    facts: {
      base: 'release-26.05',
      maxRebuildCount: 999,
      onlyChangedFile: 'pkgs/os-specific/linux/kernel/common-config.nix',
    },
    expected: 'possible-mass-rebuild',
  },
  {
    name: 'kernel common-config exemption doesn\'t suppress a definite mass rebuild on master',
    facts: {
      base: 'master',
      maxRebuildCount: 1000,
      onlyChangedFile: 'pkgs/os-specific/linux/kernel/common-config.nix',
    },
    expected: 'mass-rebuild',
  },
```
