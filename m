From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init phrog package and displayManager module
Date: Mon, 02 Nov 2026 11:41:13 +0000
Message-ID: <558022.rc4441932242@nixpkgs.nixlore.dev>
In-Reply-To: <558022.patch.b66898c24b18@nixpkgs.nixlore.dev>
References: <558022@nixpkgs.nixlore.dev> <558022.patch.b66898c24b18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558022#discussion_r4441932242
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/phrog.nix b/nixos/tests/phrog.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +    machine.wait_for_unit("multi-user.target")
> +    machine.wait_until_succeeds("pgrep -f 'phrog.*tty1'")
> +    machine.screenshot("postboot")
> +
> +    with subtest("Log in as alice to river"):
> +      machine.sleep(5)
> +      machine.send_chars("1234\n")

Let's also take a screenshot just before typing in the PIN, so we can see the login screen:
```suggestion
      machine.screenshot("2 prelogin")
      machine.send_chars("1234\n")
```
