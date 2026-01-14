From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: document systemd-nspawn test containers
Date: Wed, 14 Jan 2026 08:25:55 +0000
Message-ID: <479968.rc2689451774@nixpkgs.nixlore.dev>
In-Reply-To: <479968.r3659469833@nixpkgs.nixlore.dev>
References: <479968@nixpkgs.nixlore.dev> <479968.r3659469833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479968#discussion_r2689451774
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/test-containers.nix b/nixos/tests/test-containers.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  testScript = /* python */ ''
> +    c1.start()
> +    c2.start()
> +    c12.start()
> +
> +    c1.succeed("echo hello > /hello.txt")
> +    c1.copy_from_vm("/hello.txt")

The method `copy_from_vm` is deprecated in favor of `copy_from_machine`. The test should use the new method name for consistency.
```suggestion
    c1.copy_from_machine("/hello.txt")
```
