From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiredtiger: 3.2.1 -> 11.3.1
Date: Mon, 08 Dec 2025 11:01:31 +0000
Message-ID: <438117.rc2598167740@nixpkgs.nixlore.dev>
In-Reply-To: <438117.patch.67f6cbc0c06b@nixpkgs.nixlore.dev>
References: <438117@nixpkgs.nixlore.dev> <438117.patch.67f6cbc0c06b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438117#discussion_r2598167740
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wiredtiger/package.nix b/pkgs/by-name/wi/wiredtiger/package.nix

`toString` on a singleton string list is redundnant.

It is equivalent to:


```suggestion
  env.NIX_CFLAGS_COMPILE = "-Wno-array-bounds";
```

Although, IIRC `env.*` can also just take a list. If not, you can drop the `env.` as derivation-attrs can _definitely_ be lists.


```suggestion
  env.NIX_CFLAGS_COMPILE = [ "-Wno-array-bounds" ];
```
