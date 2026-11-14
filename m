From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/boot: Fix ubootExtlinux test
Date: Sat, 14 Nov 2026 17:33:02 +0000
Message-ID: <586064.c6881512735@nixpkgs.nixlore.dev>
In-Reply-To: <586064@nixpkgs.nixlore.dev>
References: <586064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586064#issuecomment-6881512735
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

U-Boot keeps running into this problem across many types of hardware as the kernel keeps getting bigger. I've submitted patches upstream before for certain devices; I don't remember if they were all accepted. In nixpkgs, I see there is precedent in another of the tests to override the addresses in the test itself: https://github.com/Luflosi/nixpkgs/blob/ef1590771889d8bd3a2ba2e17ae5c0c997f57a4e/nixos/tests/optee.nix#L16-L22.

It really seems like U-Boot needs some kind of dynamic image placement support or this will keep happening.
