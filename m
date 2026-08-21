From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci: Flag mass rebuilds on staging-nixos
Date: Fri, 21 Aug 2026 15:53:26 +0000
Message-ID: <553786.rc3831693501@nixpkgs.nixlore.dev>
In-Reply-To: <553786.patch.30a8636adf7e@nixpkgs.nixlore.dev>
References: <553786@nixpkgs.nixlore.dev> <553786.patch.30a8636adf7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553786#discussion_r3831693501
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/check-target-branch-policy.test.ts b/ci/github-script/check-target-branch-policy.test.ts
> @@ -0,0 +1,220 @@
> [...]
> +  },
> +  {
> +    name: 'allows NixOS test rebuilds on staging-nixos',
> +    facts: { base: 'staging-nixos', rebuildsAllTests: true },
> +    expected: 'dismiss',
> +  },
> +  {
> +    name: 'does not call a NixOS test rebuild on staging-nixos a possible mass rebuild',

I think this describes the test slightly better:
```suggestion
    name: 'does not flag a possible mass rebuild when staging-nixos rebuilds all NixOS tests',
```
