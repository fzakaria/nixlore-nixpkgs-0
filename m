From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qemu-vm: 9p -> virtiofs
Date: Fri, 21 Aug 2026 13:59:47 +0000
Message-ID: <552774.rc3830817016@nixpkgs.nixlore.dev>
In-Reply-To: <552774.rc3792853503@nixpkgs.nixlore.dev>
References: <552774@nixpkgs.nixlore.dev> <552774.rc3792853503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552774#discussion_r3830817016
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/hibernate.nix b/nixos/tests/hibernate.nix
> @@ -29,7 +29,9 @@ makeTest {
>          powerManagement.resumeCommands = "systemctl --no-block restart backdoor.service";
>  
>          virtualisation.emptyDiskImages = [ (2 * config.virtualisation.memorySize) ];
> +        # virtiofs doesn't support hibernation

I'll add a mention but this was always the case with any shared filesystem. It never worked with 9p it just silently failed with the shared and xchg 9p mounts. That's why in the test, the Nix Store is on an erofs image.
