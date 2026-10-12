From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.command-not-found: init
Date: Mon, 12 Oct 2026 19:16:26 +0000
Message-ID: <512785.rc4251534130@nixpkgs.nixlore.dev>
In-Reply-To: <512785.r5494866869@nixpkgs.nixlore.dev>
References: <512785@nixpkgs.nixlore.dev> <512785.r5494866869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512785#discussion_r4251534130
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/command-not-found/default.nix b/nixos/tests/command-not-found/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    assert cfg.enable;
> +    assert !nodes.machineWithoutCommandNotFound.programs.command-not-found.enable;
> +    assert !nodes.machineMinimalProfile.programs.command-not-found.enable;
> +
> +    /* python */ ''
> +      machine.start()
> +      stdout = machine.fail("command-not-found 2>&1 this-command-doesnt-exist")
> +      assert "this-command-doesnt-exist: command not found" in stdout

Similar idea here: Consider adding an assertion message (`assert <condition>, <message>`) to explain the expected behavior. Otherwise a failing test would just output `AssertionError` without much context, which isn't very useful.
