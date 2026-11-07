From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tayga: fix for Linux >= 7.3.3
Date: Sat, 07 Nov 2026 08:02:05 +0000
Message-ID: <584225.rc4500786758@nixpkgs.nixlore.dev>
In-Reply-To: <584225.rc4499351346@nixpkgs.nixlore.dev>
References: <584225@nixpkgs.nixlore.dev> <584225.rc4499351346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584225#discussion_r4500786758
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tayga.nix b/nixos/tests/tayga.nix
> @@ -277,6 +277,12 @@
>        with subtest("Wait for tayga"):
>          router.wait_for_unit("tayga.service")
>  
> +      with subtest("The tun device is owned by the tayga user"):
> +        # Linux >= 7.3.3 requires CAP_NET_ADMIN to attach to an ownerless
> +        # tun device, which tayga does not have.

I meant that we run tayga without that capability, and so the test ensures that the tayga user actually owns the tun.
