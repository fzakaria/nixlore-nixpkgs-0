From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/github-runner: nodeRuntimes option has no effect
Date: Thu, 21 Aug 2025 00:26:00 +0000
Message-ID: <434830.c3208535157@nixpkgs.nixlore.dev>
In-Reply-To: <434830@nixpkgs.nixlore.dev>
References: <434830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434830#issuecomment-3208535157
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The conditional override introduced in #286063 unfortunately doesn't work. `old` [doesn't contain any default arguments](https://github.com/NixOS/nixpkgs/issues/66546), so `hasAttr` returns false.

https://github.com/NixOS/nixpkgs/blob/7dfc1fef7295f212aaee7c5c2663304661f53f0f/nixos/modules/services/continuous-integration/github-runner/service.nix#L45-L47

I usually work around this with `lib.functionArgs`.

```nix
lib.hasAttr "nodeRuntimes" (lib.functionArgs cfg.package.override)
```

Given that `nodeRuntimes` was added way back in August 2023, I think it's reasonable to remove this conditional entirely.
