From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: convert most of radio to by-name
Date: Sun, 19 Apr 2026 23:49:31 +0000
Message-ID: <510598.rc3107708172@nixpkgs.nixlore.dev>
In-Reply-To: <510598@nixpkgs.nixlore.dev>
References: <510598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510598#discussion_r3107708172
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtl-sdr-blog/package.nix b/pkgs/by-name/rt/rtl-sdr-blog/package.nix
> @@ -0,0 +1,3 @@
> +{ rtl-sdr }:

For things like this we should allow overrides like so:

```
{ rtl-sdr, ... }@args:

rtl-sdr.override args
```

Then we'll need to propagate that pattern down to all the consuming packages too.
