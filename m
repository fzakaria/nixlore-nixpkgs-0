From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: use tags instead of rev, remove unnecessary string interpolation
Date: Tue, 30 Dec 2025 16:10:19 +0000
Message-ID: <473846.c3699815958@nixpkgs.nixlore.dev>
In-Reply-To: <473846@nixpkgs.nixlore.dev>
References: <473846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473846#issuecomment-3699815958
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe there are a lot of indirect changes. Im not seeing a good way to skip these without doing some heuristics (which you've done). E.g. a dependency of part-db.src changed in this PR. The way the script works is it will look at the attribute `part-db.src` before and after building it and compare them. 

It seems for part-db.src there is a mismatched hash in a dependency for it. It's not changed by this PR AFAICT. https://instance-20251227-2125.tail5ca7.ts.net/srcbot/logs/473846/part-db.src.log and also on 3e2499d5539c16d0d173ba53552a4ff8547f4539 (aka a commit of nixpkgs prior to this PR):

```
> nix-build --expr 'with import /home/jrestivo/dev/nixpkgs {config.allowUnfree = true;}; part-db.src' --substituters ""
error: hash mismatch in fixed-output derivation '/nix/store/7y28xl6qqs8pf232vpb9sfwd30j14rv1-nix-community-composer-local-repo-plugin-vendor-1.1.0.drv':
         specified: sha256-SL3HiYTVaUwcEfnRO932MWgOP1VRkxTl3lxLbW0qiTY=
            got:    sha256-cup8maS9NkhdqTHoKJaH7r7AJQdkflWTvM6uIuxMPX0=
error: Cannot build '/nix/store/6r2axvsl6l3yl75kjwq86nwcm299n29w-nix-community-composer-local-repo-plugin-1.1.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/54z5dycvwll2z90kpmj6rh188az9bv1y-nix-community-composer-local-repo-plugin-1.1.0
error: Build failed due to failed dependency
error: Cannot build '/nix/store/a73527b2xsmwijkwql850ry49cms0gfx-part-db-1.14.5.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/nlzm1k8gzdcqg1jzb3251k5f34jcbfwy-part-db-1.14.5
error: Cannot build '/nix/store/n67ayqzf1jb8kf27h0j76xi3szzx6cm2-part-db-composer-repository-1.14.5.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1chlpzf9znaaiarzy70m76mysl342c59-part-db-composer-repository-1.14.5
error: Build failed due to failed dependency
```

> Would you mind sharing your script ?

Absolutely! I'm cleaning up the script and will ping once with the repo+instructions to run soon. I'm gettting side tracked because I want to also build the attribute before if it fails after to flag these things as false positives.
