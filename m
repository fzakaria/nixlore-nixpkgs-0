From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/grub: fix the EFI tests on aarch64 and read the menu as linear text
Date: Wed, 09 Sep 2026 11:13:22 +0000
Message-ID: <557215.rc3967712817@nixpkgs.nixlore.dev>
In-Reply-To: <557215.rc3947719716@nixpkgs.nixlore.dev>
References: <557215@nixpkgs.nixlore.dev> <557215.rc3947719716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557215#discussion_r3967712817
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

I think the meta.platform attribute should controls whether the NixOS test can be run (built) on a certain system, not whether the software being tested inside the VM supports that platform. 

Since there's nothing fundamentally stopping a darwin system from running qemu and the NixOS test inside it (in fact, it seems it should [already work](https://github.com/NixOS/nixpkgs/pull/282401)), I think it's actually counterproductive to mark it as broken.
