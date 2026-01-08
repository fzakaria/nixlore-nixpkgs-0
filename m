From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Thu, 08 Jan 2026 15:51:59 +0000
Message-ID: <478109.rc2672906211@nixpkgs.nixlore.dev>
In-Reply-To: <478109.patch.6d466ecb8ede@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.patch.6d466ecb8ede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2672906211
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -1296,3 +1409,174 @@ def switch_root(self) -> None:
> [...]
> +            },
> +            stdin=subprocess.PIPE,
> +            stdout=subprocess.PIPE,
> +        )
> +
> +        self.pid = self.process.pid
> +
> +        self.log(f"system-nspawn running (pid {self.pid})")

The logging message has a typo: "system-nspawn" should be "systemd-nspawn" (with the 'd').
```suggestion
        self.log(f"systemd-nspawn running (pid {self.pid})")
```
