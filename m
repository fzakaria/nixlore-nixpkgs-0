From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init phrog package and displayManager module
Date: Tue, 08 Sep 2026 13:52:42 +0000
Message-ID: <558022.rc3958613333@nixpkgs.nixlore.dev>
In-Reply-To: <558022.rc3944851097@nixpkgs.nixlore.dev>
References: <558022@nixpkgs.nixlore.dev> <558022.rc3944851097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558022#discussion_r3958613333
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/phrog.nix b/nixos/tests/phrog.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +    with subtest("Log in as alice to river"):
> +      machine.send_chars("\n")
> +      machine.send_chars("alice\n")
> +      machine.sleep(1)
> +      machine.send_chars("foobar\n")
> +      machine.sleep(1)
> +      machine.wait_until_succeeds("pgrep -u alice river")

No you're right, not sure how I convinced myself that this passed locally as it could not. During followup of your review feedback I'd accidentally replaced the default phrog package with phoc. I've fixed that and simplified the test a bit now to remove unneccessary waits, and also included it in passthru for the phrog package. At least it now passes on my machine, both built interactively and directly.
