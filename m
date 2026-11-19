From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] chicken: Run egg tests in installCheckPhase
Date: Thu, 19 Nov 2026 18:01:33 +0000
Message-ID: <573155.rc4632944339@nixpkgs.nixlore.dev>
In-Reply-To: <573155.patch.570427c3f2e0@nixpkgs.nixlore.dev>
References: <573155@nixpkgs.nixlore.dev> <573155.patch.570427c3f2e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573155#discussion_r4632944339
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
> @@ -400,6 +505,8 @@ in
>    # cond-expand has no chicken-5 clause any more
>    slib-wt-tree = broken;
>    srfi-137 = broken;
> +  # modules are installed with incorrect filenames for some reason, making them unimportable
> +  srfi-227 = broken;

For these three new broken packages:

```
  srfi-227 = broken;
  pebble = broken;
  raylib = broken;
```

Any chance this is a breaking change for anyone?  The comment for the first one makes it sound like it would have been unusable anyway, but what about the others?
