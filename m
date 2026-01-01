From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tk-8_5: fix GCC 15 compatibility
Date: Thu, 01 Jan 2026 08:39:06 +0000
Message-ID: <475818.c3703420941@nixpkgs.nixlore.dev>
In-Reply-To: <475818@nixpkgs.nixlore.dev>
References: <475818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475818#issuecomment-3703420941
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you want to have something like
```nix
  env = lib.optionalAttrs (lib.versionOlder tcl.version "8.6") {
    NIX_CFLAGS_COMPILE = "-std=gnu17";
  };
```
so that the default 8.6 isn't rebuilt.  (and submit against `master`; note that `staging-next` is even empty right now)  Also note that the condition you wrote seems reversed than intended, applying on all versions that we have now.
