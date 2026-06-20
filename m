From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modular-services: add portable `process.environment`
Date: Sat, 20 Jun 2026 10:44:10 +0000
Message-ID: <518860.rc3446009598@nixpkgs.nixlore.dev>
In-Reply-To: <518860.rc3404480855@nixpkgs.nixlore.dev>
References: <518860@nixpkgs.nixlore.dev> <518860.rc3404480855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518860#discussion_r3446009598
X-GitHub-Login: KiaraGrouwstra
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

sounds good, i can switch to that once it lands
