From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memos: 0.29.0 -> 0.29.1
Date: Sat, 27 Jun 2026 10:33:29 +0000
Message-ID: <528437.c4816777012@nixpkgs.nixlore.dev>
In-Reply-To: <528437@nixpkgs.nixlore.dev>
References: <528437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528437#issuecomment-4816777012
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey! May I kindly ask to backport v0.29.1 to 26.05?
> 
> Reason is, I (wanna) use [MoeMemos](https://github.com/mudkipme/MoeMemosAndroid) (on Android), which doesn't support v0.25.3, the current version with 26.05 (based on Memos API changes).
> 
> Thank you and KR

The api change in 0.27 is a major breaking change and wouldn't fullfill backporting rules for nixpkgs.
While i can not backport 0.29, i will backport my (and others) changes to make it easier to override and use with moe.

https://github.com/NixOS/nixpkgs/pull/535978

When this is merged you should be able to override memos with the following:
```nix
  memos = pkgs.memos.overrideAttrs (prevAttrs: {
    version = "0.29.1";
    vendorHash = "sha256-6oJgxhGS7aD3I0umTQuVMLzcOhzf53g4TZcCtkKrrc8=";
    src = prevAttrs.src.override { hash = "sha256-bc9NWP/CauR3gKBOPFg8urD9dSUq0jtfwQOknkPbX0s="; };
    memos-web = prevAttrs.memos-web.overrideAttrs (prevWebAttrs: {
      pnpmDeps = prevWebAttrs.pnpmDeps.override {
        hash = "sha256-wj8Rh1/wYDKIrJQgdoJBtoP2xeQnrUBORE2Gegxwim0=";
      };
    });
  });
```

Cheers
