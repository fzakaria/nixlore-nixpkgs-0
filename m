From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut: build against electron_42
Date: Sat, 30 May 2026 01:43:23 +0000
Message-ID: <525383.rc3327798054@nixpkgs.nixlore.dev>
In-Reply-To: <525383.rc3322559627@nixpkgs.nixlore.dev>
References: <525383@nixpkgs.nixlore.dev> <525383.rc3322559627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525383#discussion_r3327798054
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/losslesscut/package.nix b/pkgs/by-name/lo/losslesscut/package.nix
> @@ -4,7 +4,7 @@
>    stdenv,
>    yarn-berry_4,
>    nodejs_24,
> -  electron_39,
> +  electron_42,

Unpinning electron would in theory also suggest that we should unpin nodejs: electron only officially supports one version of nodejs. Although electron_39 is supposed to be used with nodejs_22 yet worked fine.

I would really like a smoke test (make sure it runs, and exports a file) any time electron or nodejs major version changes, the best way to ensure that would seem to be pinning them. I don't think that will happen when the major version that `electron` points to is changed.

The time period from an electron release to EOL is 24 weeks (~5.5months). Basically this will need a manual update every nixos release. That doesn't seem too bad, right?

Electron EOL info: https://endoflife.date/electron https://www.electronjs.org/blog/8-week-cadence
