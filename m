From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] backrest.services.default: init
Date: Mon, 13 Jul 2026 00:46:14 +0000
Message-ID: <541020.rc3567484730@nixpkgs.nixlore.dev>
In-Reply-To: <541020.patch.85c000dd170b@nixpkgs.nixlore.dev>
References: <541020@nixpkgs.nixlore.dev> <541020.patch.85c000dd170b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541020#discussion_r3567484730
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/backrest/modular-service.nix b/nixos/tests/backrest/modular-service.nix
> @@ -0,0 +1,49 @@
> [...]
> +    machine.wait_for_open_port(9898)
> +
> +    machine.succeed("curl -fsS http://localhost:9898")
> +
> +    # Trigger a backup manually via the API and wait for it to complete
> +    machine.succeed("""curl -fsS -X POST -H 'Content-Type: application/json' -d '{"value": "test-backup"}' http://localhost:9898/v1.Backrest/Backup""")
> +
> +    restic_cmd = "${hostPkgs.restic}/bin/restic -r /var/lib/backrest/restic-repo --password-file /srv/restic-password"

If the command is not running on host then we should use `pkgs` of the machine config. so I might move restic to `environment.systemPackages`. (`hostPkgs` when running using `subprocess.run` or `os.system`)
