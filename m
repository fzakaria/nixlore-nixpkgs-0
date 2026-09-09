From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/grub: fix the EFI tests on aarch64 and read the menu as linear text
Date: Wed, 09 Sep 2026 07:20:05 +0000
Message-ID: <557215.rc3965696622@nixpkgs.nixlore.dev>
In-Reply-To: <557215.rc3947719716@nixpkgs.nixlore.dev>
References: <557215@nixpkgs.nixlore.dev> <557215.rc3947719716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557215#discussion_r3965696622
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/os-prober.nix b/nixos/tests/os-prober.nix
> @@ -69,6 +69,11 @@ import ./make-test-python.nix (
>    {
>      name = "os-prober";
>  
> +    meta = {

GRUB is more or less linux-specific. 

You can use it for FreeBSD too but it's frowned upon. It does not make sense to test GRUB on platforms it's not supported on.

Sure, you could extend tests to FreeBSD, but Nixpkgs hasn't expanded to *BSD.
