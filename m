From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ERR_PNPM_NO_OFFLINE_TARBALL for various PNPM packages
Date: Mon, 28 Jul 2025 17:04:38 +0000
Message-ID: <426636.c3128176580@nixpkgs.nixlore.dev>
In-Reply-To: <426636@nixpkgs.nixlore.dev>
References: <426636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426636#issuecomment-3128176580
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can verify what you probably already know, and that is:
```sh
git checkout c5b890c4139f854329caa6232c02fe2a592f3847 pkgs/build-support/setup-hooks/patch-shebangs.sh
```

Makes it build again.

I've looked through the code changes and they look like they do the same thing on the surface, but must be something with the in-place `sed` update and the new approach. Will try to investigate the result to find out what.
