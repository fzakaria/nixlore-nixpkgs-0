From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tuliprox: init at 3.1.7
Date: Sun, 23 Nov 2025 03:59:12 +0000
Message-ID: <453861.rc2553757907@nixpkgs.nixlore.dev>
In-Reply-To: <453861.patch.aaa5f8f85e1e@nixpkgs.nixlore.dev>
References: <453861@nixpkgs.nixlore.dev> <453861.patch.aaa5f8f85e1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453861#discussion_r2553757907
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tuliprox.nix b/nixos/tests/tuliprox.nix
> @@ -0,0 +1,19 @@
> [...]
> +        enable = true;
> +      };
> +    };
> +
> +  testScript = ''
> +    machine.wait_for_unit("multi-user.target")
> +    machine.wait_for_open_port(8901)
> +    machine.succeed("curl -vvv -s http://127.0.0.1:8901/")

```suggestion
    machine.succeed("curl -v -s http://127.0.0.1:8901/")
```
we do not need to spam the logs in that detail
