From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: only require kvm system features when forceAccel is set
Date: Thu, 28 May 2026 19:35:56 +0000
Message-ID: <524345.rc3320215945@nixpkgs.nixlore.dev>
In-Reply-To: <524345.rc3303466753@nixpkgs.nixlore.dev>
References: <524345@nixpkgs.nixlore.dev> <524345.rc3303466753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524345#discussion_r3320215945
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
> @@ -58,14 +58,14 @@ let
>        };
>        kvm = mkOption {
>          type = types.bool;
> -        default = isLinux;
> -        defaultText = lib.literalMD "`true` if built to run on Linux.";
> +        default = config.qemu.forceAccel && isLinux;

> Not sure why anyone would do that since in the past both were required to run any nixos tests.

We shouldn't just worry about the past, right? We should also worry about people misconfiguring things in the future. I could totally see people adding the `nixos-test` feature, and never considering setting up `kvm`/`apple-vert`. Ideally we'd force them to consider *actually* enabling kvm (not just incorrectly advertising support as we did previously). IIUC, @ma27's suggestion achieves that goal.

> As I understand this would break all tests that currently rely on tcg, e.g. run on non kvm enabled linuxes since now forceAccel will default to true.

Those non kvm enabled linuxes that currently rely on running tests with tcg are (inaccurately) advertising support for kvm with `system-features = ... kvm`, though? I think it's completely correct to break those and force people to either:
- fix kvm (not just advertise it as a system feature)
- turn off kvm as a required feature for the tests they want to run
