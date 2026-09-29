From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stirling-pdf: 2.14.3 -> 3.1.0
Date: Tue, 29 Sep 2026 17:28:31 +0000
Message-ID: <568090.rc4136410097@nixpkgs.nixlore.dev>
In-Reply-To: <568090.rc4133553659@nixpkgs.nixlore.dev>
References: <568090@nixpkgs.nixlore.dev> <568090.rc4133553659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568090#discussion_r4136410097
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/stirling-pdf.nix b/nixos/tests/stirling-pdf.nix
> @@ -0,0 +1,79 @@
> [...]
> +      virtualisation.memorySize = 2048;
> +    };
> +
> +  testScript = ''
> +    machine.start()
> +    machine.wait_for_unit("stirling-pdf.service")
> +    machine.wait_until_succeeds(
> +        "curl -fsS http://127.0.0.1:${toString port}/api/v1/info/status | grep -q '3.0.1'"

Fixed. The test now reads the version from `pkgs.stirling-pdf-free`, the package it runs, so the update script does not need to edit the test.

This reply was drafted with Codex (GPT-6) and reviewed by me.
