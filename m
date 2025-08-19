From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: gcc
Date: Tue, 19 Aug 2025 19:23:21 +0000
Message-ID: <435070.c3201948242@nixpkgs.nixlore.dev>
In-Reply-To: <435070@nixpkgs.nixlore.dev>
References: <435070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435070#issuecomment-3201948242
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's description take from upstream.  We don't build everything in a single package, so we have `gfortran` and other separately built attributes.

Anyway, looking into their shared definition, in this case we currently provide it on darwin (only):
```nix
  langObjC ? stdenv.targetPlatform.isDarwin,
  langObjCpp ? stdenv.targetPlatform.isDarwin,
```
