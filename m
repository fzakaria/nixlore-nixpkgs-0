From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autokuma: init module
Date: Tue, 21 Apr 2026 16:01:31 +0000
Message-ID: <509610.rc3118768619@nixpkgs.nixlore.dev>
In-Reply-To: <509610.patch.2d25e7db1721@nixpkgs.nixlore.dev>
References: <509610@nixpkgs.nixlore.dev> <509610.patch.2d25e7db1721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509610#discussion_r3118768619
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/autokuma.nix b/nixos/tests/autokuma.nix
> @@ -0,0 +1,92 @@
> [...]
> +    machine.systemctl("start autokuma")
> +    machine.wait_for_unit("autokuma.service")
> +
> +    # give autokuma time to register everything
> +    machine.succeed("sleep 5")
> +
> +    # get all monitors from uptime kuma (using the kuma cli provided by autokuma)
> +    monitors = machine.succeed("kuma monitor list --url 'http://localhost:3001' --username 'admin' --password 'pa55word'")

```suggestion
    monitors = machine.succeed("kuma monitor list --url '${kumaUrl}' --username '${kumaUser}' --password '${kumaPassword}'")
```
