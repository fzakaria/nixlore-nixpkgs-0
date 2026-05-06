From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windscribe: init at 2.23.12
Date: Wed, 06 May 2026 23:31:46 +0000
Message-ID: <507477.rc3198123861@nixpkgs.nixlore.dev>
In-Reply-To: <507477.patch.1b45d07a431d@nixpkgs.nixlore.dev>
References: <507477@nixpkgs.nixlore.dev> <507477.patch.1b45d07a431d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507477#discussion_r3198123861
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/windscribe.nix b/nixos/tests/windscribe.nix
> @@ -0,0 +1,21 @@
> [...]
> +    machine.succeed("test -S /var/run/windscribe/helper.sock")
> +    machine.succeed("test -f /etc/windscribe/platform")
> +    machine.succeed("test -d /opt/windscribe")
> +    machine.succeed("mountpoint -q /opt/windscribe")
> +    machine.succeed("test -x /opt/windscribe/helper")
> +    machine.succeed("test -x /opt/windscribe/windscribeopenvpn")
> +    machine.succeed("test -x /opt/windscribe/windscribewstunnel")
> +    machine.succeed("/opt/windscribe/windscribeopenvpn --version")

We should test functionality, not if files exst.
