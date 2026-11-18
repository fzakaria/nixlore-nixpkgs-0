From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] playit: init at 2.1.0, nixos/playit: init module
Date: Wed, 18 Nov 2026 13:50:08 +0000
Message-ID: <587981.rc4615008662@nixpkgs.nixlore.dev>
In-Reply-To: <587981.patch.320875c76dee@nixpkgs.nixlore.dev>
References: <587981@nixpkgs.nixlore.dev> <587981.patch.320875c76dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587981#discussion_r4615008662
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261118135008.gXdQmLfCVftf_xpenOfojl1YLIXb2xyZFzDOgtUx44Q@z>

> diff --git a/nixos/tests/playit.nix b/nixos/tests/playit.nix
> @@ -0,0 +1,53 @@
> [...]
> +        machine.succeed("test \"$(stat -L -c %a /var/lib/playit)\" = 700")
> +        machine.wait_for_file("/var/lib/playit/certs/ca.pem")
> +        machine.wait_for_file("/var/log/playit/playit.log")
> +
> +    with subtest("exec arguments"):
> +        machine.succeed("grep -qF -- '--secret-path ''${CREDENTIALS_DIRECTORY}/secret' /etc/systemd/system/playit.service")
> +        machine.succeed("grep -qF -- '--log-path ''${LOGS_DIRECTORY}/playit.log' /etc/systemd/system/playit.service")
> +        machine.succeed("grep -qF -- '--cert-dir ''${STATE_DIRECTORY}/certs' /etc/systemd/system/playit.service")

```suggestion
```
no need to test the module system
