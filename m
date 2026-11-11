From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/bootvine: init NixOS module
Date: Wed, 11 Nov 2026 16:08:52 +0000
Message-ID: <586741.rc4540248835@nixpkgs.nixlore.dev>
In-Reply-To: <586741.patch.bc99d58177b5@nixpkgs.nixlore.dev>
References: <586741@nixpkgs.nixlore.dev> <586741.patch.bc99d58177b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586741#discussion_r4540248835
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/bootvine.nix b/nixos/tests/bootvine.nix
> @@ -0,0 +1,90 @@
> [...]
> +    # Hold the initrd and stage 2 up until test script can look at it
> +    boot.initrd.systemd.services.hold-initrd = {
> +      wantedBy = [ "initrd.target" ];
> +      before = [ "initrd.target" ];
> +      unitConfig.DefaultDependencies = false;
> +      serviceConfig = {
> +        Type = "oneshot";
> +        ExecStart = "/bin/sh -c 'until [ -e /run/release-initrd ]; do sleep 0.1; done'";

Does `script` do the same here as `/bin/sh -c`?
