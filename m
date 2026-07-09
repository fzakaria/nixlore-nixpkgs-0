From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvox: init at 8.26.2
Date: Thu, 09 Jul 2026 18:00:49 +0000
Message-ID: <496295.rc3553750811@nixpkgs.nixlore.dev>
In-Reply-To: <496295.patch.5778a66cc796@nixpkgs.nixlore.dev>
References: <496295@nixpkgs.nixlore.dev> <496295.patch.5778a66cc796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496295#discussion_r3553750811
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvox/package.nix b/pkgs/by-name/op/openvox/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    mainProgram = "puppet";
> +    maintainers = with lib.maintainers; [ skyethepinkcat ];
> +  };
> +  # Workaround `bundlerApp` not specifying `__structuredAttrs = true` for its result package.
> +  # TODO(@skyethepinkcat): Revert/remove after PR #539303 lands on the master branch.
> +}).overrideAttrs
> +  {
> +    __structuredAttrs = true;

```suggestion
  # Workaround `bundlerApp` not specifying `__structuredAttrs = true` and `strictDeps = true` for its result package.
}).overrideAttrs
  {
    # TODO(@ShamrockLee, @skyethepinkcat): Revert/remove after PR #539303 lands on the master branch.
    __structuredAttrs = true;
    # TODO(@ShamrockLee, @skyethepinkcat): Revert/remove after PR #540069 lands on the master branch.
    strictDeps = true;
```

I opened PR #540069
- #540069

Hope it will pass then.
