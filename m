From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init phrog package and displayManager module
Date: Mon, 09 Nov 2026 21:36:02 +0000
Message-ID: <558022.rc4518264828@nixpkgs.nixlore.dev>
In-Reply-To: <558022.patch.b66898c24b18@nixpkgs.nixlore.dev>
References: <558022@nixpkgs.nixlore.dev> <558022.patch.b66898c24b18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558022#discussion_r4518264828
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/phrog.nix b/nixos/tests/phrog.nix
> @@ -0,0 +1,47 @@
> [...]
> +    with subtest("Log in as alice to river"):
> +      machine.wait_for_text("Password:")
> +      machine.screenshot("2 prelogin")
> +      machine.send_chars("1234\n")
> +      machine.wait_until_succeeds("pgrep -u alice river")
> +      machine.sleep(5)
> +      machine.succeed("pgrep -u alice river")
> +      machine.screenshot("postlogin")

```suggestion
      machine.screenshot("3 postlogin")
```
