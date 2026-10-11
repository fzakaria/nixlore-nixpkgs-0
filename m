From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/check-target-branch-policy: add exemption for kernel config
Date: Sun, 11 Oct 2026 01:03:33 +0000
Message-ID: <572634.rc4239799673@nixpkgs.nixlore.dev>
In-Reply-To: <572634.rc4239764110@nixpkgs.nixlore.dev>
References: <572634@nixpkgs.nixlore.dev> <572634.rc4239764110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572634#discussion_r4239799673
X-GitHub-Login: zowoq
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

It does happen occasionally but not often enough that it needs an exemption.
