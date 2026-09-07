From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/grub: fix the EFI tests on aarch64 and read the menu as linear text
Date: Mon, 07 Sep 2026 08:07:34 +0000
Message-ID: <557215.rc3947719716@nixpkgs.nixlore.dev>
In-Reply-To: <557215@nixpkgs.nixlore.dev>
References: <557215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557215#discussion_r3947719716
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/os-prober.nix b/nixos/tests/os-prober.nix
> @@ -69,6 +69,11 @@ import ./make-test-python.nix (
>    {
>      name = "os-prober";
>  
> +    meta = {

This seems overly zealous. I don't think it's something that each individual test should set, unless what is being tested is really linux-specific.

I'm not sure if it's actually true, but even if it currently is, it may not be true in the future if the test infra is updated to support running on non-linux.
