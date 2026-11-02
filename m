From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init phrog package and displayManager module
Date: Mon, 02 Nov 2026 11:27:38 +0000
Message-ID: <558022.rc4441814086@nixpkgs.nixlore.dev>
In-Reply-To: <558022.patch.b66898c24b18@nixpkgs.nixlore.dev>
References: <558022@nixpkgs.nixlore.dev> <558022.patch.b66898c24b18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558022#discussion_r4441814086
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/phrog.nix b/nixos/tests/phrog.nix
> @@ -0,0 +1,44 @@
> [...]
> +    machine.start()
> +
> +    machine.wait_for_unit("multi-user.target")
> +    machine.wait_until_succeeds("pgrep -f 'phrog.*tty1'")
> +    machine.screenshot("postboot")
> +
> +    with subtest("Log in as alice to river"):
> +      machine.sleep(5)

This amount of sleeping was not enough when my machine was compiling something else.
Let's use OCR instead:
```suggestion
      machine.wait_for_text("Password:")
```
