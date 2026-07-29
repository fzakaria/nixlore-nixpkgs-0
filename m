From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bpfilter: init
Date: Wed, 29 Jul 2026 10:29:24 +0000
Message-ID: <543303.rc3673297768@nixpkgs.nixlore.dev>
In-Reply-To: <543303.patch.02a037e5fe47@nixpkgs.nixlore.dev>
References: <543303@nixpkgs.nixlore.dev> <543303.patch.02a037e5fe47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543303#discussion_r3673297768
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bpfilter.nix b/nixos/modules/services/networking/bpfilter.nix
> @@ -0,0 +1,472 @@
> [...]
> +          wants = [ "network-pre.target" ];
> +          wantedBy = [
> +            "network-pre.target"
> +            "multi-user.target"
> +          ];
> +          reloadIfChanged = true;
> +
> +          unitConfig.ConditionPathIsDirectory = "/sys/fs/bpf";

This feels a bit spooky to me. Quoting `systemd.unit(5)`:

> The AssertArchitecture=, AssertVirtualization=, ... options are similar to conditions but cause the start job to fail (instead of being skipped).

So if the kernel for any reason does not boot with the bpf kernel module loaded, the firewall will just silently not start and the machine would let any traffic pass and the sysadmin would have no idea.

I really think this should be an `Assert*` at the very least, so systemd has some chance to trigger an alert. Personally, I'd probably even prefer to have another networking unit configured as `BindsTo=bpfilter.service` so that network gets completely cut off if the firewall fails, but that might be an unreasonable default.
