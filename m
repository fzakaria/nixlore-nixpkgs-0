From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Thu, 08 Jan 2026 15:52:01 +0000
Message-ID: <478109.rc2672906335@nixpkgs.nixlore.dev>
In-Reply-To: <478109.patch.6d466ecb8ede@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.patch.6d466ecb8ede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2672906335
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -554,118 +875,49 @@ def execute(
> [...]
> +        try:
> +            subprocess.run(
> +                ["socat", address, f"FD:{self.shell.fileno()}"],
> +                pass_fds=[self.shell.fileno()],
> +            )
> +            # allow users to cancel this command without breaking the test
> +        except KeyboardInterrupt:
> +            pass

'except' clause does nothing but pass and there is no explanatory comment.
```suggestion
            # User interrupted interactive shell session; do not treat as test failure.
            self.log("Interactive shell session interrupted by user (KeyboardInterrupt).")
```
