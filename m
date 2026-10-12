From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.command-not-found: init
Date: Mon, 12 Oct 2026 19:12:20 +0000
Message-ID: <512785.rc4251499352@nixpkgs.nixlore.dev>
In-Reply-To: <512785.r5494866869@nixpkgs.nixlore.dev>
References: <512785@nixpkgs.nixlore.dev> <512785.r5494866869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512785#discussion_r4251499352
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/command-not-found/default.nix b/nixos/tests/command-not-found/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    let
> +      cfg = nodes.machine.programs.command-not-found;
> +    in
> +
> +    # Check auto-enable config priority.
> +    assert cfg.enable;
> +    assert !nodes.machineWithoutCommandNotFound.programs.command-not-found.enable;
> +    assert !nodes.machineMinimalProfile.programs.command-not-found.enable;

From what I can tell, the majority of NixOS tests that test eval-time things are using `assertions` in their NixOS modules to do so. That may be a bit nicer for determining the root cause if these ever fail (because the failure message can be customized to contain context about the expected behavior).
