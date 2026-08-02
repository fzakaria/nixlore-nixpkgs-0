From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/firefox: add font rendering regression test
Date: Sun, 02 Aug 2026 00:53:15 +0000
Message-ID: <548283.rc3697102510@nixpkgs.nixlore.dev>
In-Reply-To: <548283.patch.015f9007e2ef@nixpkgs.nixlore.dev>
References: <548283@nixpkgs.nixlore.dev> <548283.patch.015f9007e2ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548283#discussion_r3697102510
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/firefox/font-rendering.nix b/nixos/tests/firefox/font-rendering.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +    machine.wait_for_unit("graphical.target")
> +
> +    firefox_running.wait()
> +    with firefox_running:
> +      with subtest("1. Firefox renders the page body"):
> +        # give cage & Firefox some time to fully open
> +        machine.wait_for_text(${escapeNixString pageBody})

`machine.wait_for_text(${...})` inserts an unquoted Nix string into the Python test script, which results in invalid Python syntax (and also treats the value as a regex unintentionally). Embed the text as a Python string literal instead (e.g. via `builtins.toJSON`), and consider escaping regex metacharacters for a literal match.

This issue also appears on line 73 of the same file.
