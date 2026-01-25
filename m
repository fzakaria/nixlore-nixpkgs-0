From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/rqbit: convert to runTest
Date: Sun, 25 Jan 2026 01:16:32 +0000
Message-ID: <483516.rc2724754050@nixpkgs.nixlore.dev>
In-Reply-To: <483516.patch.6b22df9c5cbb@nixpkgs.nixlore.dev>
References: <483516@nixpkgs.nixlore.dev> <483516.patch.6b22df9c5cbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483516#discussion_r2724754050
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rqbit.nix b/nixos/tests/rqbit.nix
> @@ -1,30 +1,29 @@
> [...]
>  
> -    testScript = /* python */ ''
> -      machine.start()
> -      machine.wait_for_unit("rqbit.service")
> -      machine.wait_for_open_port(${toString port})
> +    machine.succeed("curl --fail http://localhost:${toString port}")
> +  '';
> +}

Treefmt complains about trailing newline.
```suggestion
```
