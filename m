From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: fix some tests
Date: Thu, 20 Aug 2026 12:57:37 +0000
Message-ID: <554425.rc3821745806@nixpkgs.nixlore.dev>
In-Reply-To: <554425.rc3820642540@nixpkgs.nixlore.dev>
References: <554425@nixpkgs.nixlore.dev> <554425.rc3820642540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554425#discussion_r3821745806
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-coredump.nix b/nixos/tests/systemd-coredump.nix
> @@ -35,9 +35,11 @@ in
>      {
>        imports = [ commonConfig ];
>        systemd.coredump.enable = false;
> -      systemd.package = pkgs.systemd.override {
> -        withCoredump = false;
> -      };
> +      systemd.package = lib.mkForce (

> What does this override do anyway

Well it compiles a separate systemd without coredump support. But tbh I think the test is not super useful. IMO its good enough to just test whether coredump is working and not try to test whether it is not working.

> how it helps you

I can run the test via the procedure in our readme (overriding config.systemd.package) without it failing to evaluate. It would still compile the "old" systemd for this test but that's not too much of a problem IMO.

TLDR: I'll just remove this test case with a systemd without coredump.
