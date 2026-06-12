From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modular-services: add portable `process.environment`
Date: Fri, 12 Jun 2026 15:34:47 +0000
Message-ID: <518860.rc3404480855@nixpkgs.nixlore.dev>
In-Reply-To: <518860.patch.608690995f21@nixpkgs.nixlore.dev>
References: <518860@nixpkgs.nixlore.dev> <518860.patch.608690995f21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518860#discussion_r3404480855
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/service/systemd/test.nix b/nixos/modules/system/service/systemd/test.nix
> @@ -137,6 +171,22 @@ runCommand "test-modular-service-systemd-units"
> [...]
> +      grep -F 'Environment="FOO=from-systemd"' ${toplevel}/etc/systemd/system/envvars-override.service >/dev/null
> +      ! grep -F 'FOO=from-process' ${toplevel}/etc/systemd/system/envvars-override.service
> +
> +      # process.environment null uses unexport wrapper for true unset, even when
> +      # the systemd layer has an Environment= entry for the same key.
> +      grep -F 'Environment="FOO=leaked"' ${toplevel}/etc/systemd/system/envvars-unset.service >/dev/null
> +      grep 'ExecStart=.*unexport.*FOO' ${toplevel}/etc/systemd/system/envvars-unset.service >/dev/null
> +

idea (no action required):
Make these assertions portable
- https://github.com/NixOS/nixpkgs/pull/531062

We could also keep them around if we want to be very specific about how the systemd implementation of them works, but testing the final behavior should be fine for most of them, I think.
