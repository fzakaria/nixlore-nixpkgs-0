From: "strangeglyph" <strangeglyph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sabnzbd: ensure config file exists initially
Date: Sun, 29 Mar 2026 11:00:31 +0000
Message-ID: <504535.rc3006030654@nixpkgs.nixlore.dev>
In-Reply-To: <504535.rc3005985193@nixpkgs.nixlore.dev>
References: <504535@nixpkgs.nixlore.dev> <504535.rc3005985193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504535#discussion_r3006030654
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sabnzbd-module.nix b/nixos/tests/sabnzbd-module.nix
> @@ -62,14 +57,78 @@
> [...]
>      machine.wait_until_succeeds(
>          "curl --fail -L http://localhost:8080/"
>      )
>  
>      machine.succeed("do_test")
> +
> +
> +

Yeah, you're right. Cleaned up the test script. On that note: Would it make sense to change the test script to use systemd containers instead of full VMs? With three machines the test script now takes over a minute for the boot sequence alone.
