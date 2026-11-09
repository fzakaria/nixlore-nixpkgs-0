From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init phrog package and displayManager module
Date: Mon, 09 Nov 2026 19:54:55 +0000
Message-ID: <558022.rc4517282429@nixpkgs.nixlore.dev>
In-Reply-To: <558022.rc4441854270@nixpkgs.nixlore.dev>
References: <558022@nixpkgs.nixlore.dev> <558022.rc4441854270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558022#discussion_r4517282429
X-GitHub-Login: marcusramberg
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

it's just a sanity check, but I think it's good enough given the main purpose here isn't to test river but to test phrog.
