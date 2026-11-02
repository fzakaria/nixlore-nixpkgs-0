From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init phrog package and displayManager module
Date: Mon, 02 Nov 2026 11:32:03 +0000
Message-ID: <558022.rc4441854270@nixpkgs.nixlore.dev>
In-Reply-To: <558022.patch.b66898c24b18@nixpkgs.nixlore.dev>
References: <558022@nixpkgs.nixlore.dev> <558022.patch.b66898c24b18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558022#discussion_r4441854270
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/phrog.nix b/nixos/tests/phrog.nix
> @@ -0,0 +1,44 @@
> [...]
> +    machine.screenshot("postboot")
> +
> +    with subtest("Log in as alice to river"):
> +      machine.sleep(5)
> +      machine.send_chars("1234\n")
> +      machine.wait_until_succeeds("pgrep -u alice river")
> +      machine.sleep(5)
> +      machine.succeed("pgrep -u alice river")

What is this line for? To ensure that the process doesn't crash shortly after starting?
Perhaps we should first take the screenshot and then do the check to ensure that river was running while the screenshot was being taken. Otherwise it might technically happen that river runs when we check it but then crashes before we take the screenshot.
