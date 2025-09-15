From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildKernelModule: init
Date: Mon, 15 Sep 2025 13:58:31 +0000
Message-ID: <443122.c3292318122@nixpkgs.nixlore.dev>
In-Reply-To: <443122@nixpkgs.nixlore.dev>
References: <443122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443122#issuecomment-3292318122
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, this should be documented in the manual, to help reach a point where all kernel modules are packaged like this, so in case of future changes affecting all modules (been there, done that) we can just alter the helper.

> Documentation about how to use these derivations in the NixOS manual. The first conversion is rtl8821cu which is part of kernel packages. Is this build helper suitable for pkgs/by-name? If a derivation were packaged there, how would someone use it? Is there a passthru or meta attribute for the name that ought to go in boot.kernelModules? Is that always going to be pname? How about what's in boot.extraModulePackages?

I don't think that these aspects require special handling, though: kernel modules should under no circumstances be part of by-name, but part of a kernel-specific package-set and nothing changes on how the modules are consumed, i.e. via boot.kernelModules and that's _already_ documented.
