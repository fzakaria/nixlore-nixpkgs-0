From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aurral: init at 2.8.0
Date: Sat, 05 Sep 2026 00:27:37 +0000
Message-ID: <552984.rc3938809839@nixpkgs.nixlore.dev>
In-Reply-To: <552984.patch.fc2a29cb6a5d@nixpkgs.nixlore.dev>
References: <552984@nixpkgs.nixlore.dev> <552984.patch.fc2a29cb6a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552984#discussion_r3938809839
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/aurral.nix b/nixos/tests/aurral.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  testScript = ''
> +    start_all()
> +
> +    machine.wait_for_unit("aurral.service")
> +    machine.wait_for_open_port(3001)
> +
> +    machine.succeed('curl http://localhost:3001/api/health')

This will pass on 4xx and 5xx. Is it the intention? You need to pass `--fail` to make it fail on these. (Also while at it, it may make sense to check the actual returned payload.)
