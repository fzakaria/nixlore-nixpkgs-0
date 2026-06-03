From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests.eval: init
Date: Wed, 03 Jun 2026 18:14:25 +0000
Message-ID: <477760.rc3350855825@nixpkgs.nixlore.dev>
In-Reply-To: <477760.rc3350081840@nixpkgs.nixlore.dev>
References: <477760@nixpkgs.nixlore.dev> <477760.rc3350081840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477760#discussion_r3350855825
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/eval/README.md b/pkgs/test/eval/README.md
> @@ -0,0 +1,30 @@
> [...]
> +The test harness itself is in `default.nix` and `test.py`, which reads all other `.nix` files in the directory and evaluates their tests.
> +
> +A test file can accept `pkgs` and/or `lib` as inputs and should evaluate to an attrset of test attributes.
> +Each test attribute can define:
> +
> +- `name` the assertion name printed in build logs (`string`: defaults to the attribute name)
> +- `expr` the nix expression under test (any)
> +- `stdout` the stdout expected from `nix-instantiate` (`string`: defaults to `"true\n"`)

```suggestion
- `stdout` the stdout expected from `nix-instantiate --eval` (`string`: defaults to `"true\n"`)
```

?
