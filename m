From: "MisterKartoffel" <MisterKartoffel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/command-not-found: add Nushell hook
Date: Fri, 30 Oct 2026 01:13:43 +0000
Message-ID: <580582.c6512472324@nixpkgs.nixlore.dev>
In-Reply-To: <580582@nixpkgs.nixlore.dev>
References: <580582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580582#issuecomment-6512472324
X-GitHub-Login: MisterKartoffel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: upon reflection (and reading `command-not-found.pl`), I realized this solution doesn't work for `$env.NIX_AUTO_RUN = 1` or `$env.NIX_AUTO_RUN_INTERACTIVE = 1`, since `| complete` captures every output and causes the prompt / subsequent command to fail.

The simplest solution would be to ignore those cases:
```nushell
$env.config.hooks.command_not_found = {|command|
  if $env.NIX_AUTO_RUN == 1 or $env.NIX_AUTO_RUN_INTERACTIVE == 1 {
    null
  } else {
    let result = ^command-not-found | complete
    $result.stdout + $result.stderr | str trim
  }
}
```

But it's also possible to elaborate on that by falling back to the default handler if `command-not-found` can't find a command:
```nushell
$env.config.hooks.command_not_found = {|command|
  if $env.NIX_AUTO_RUN == 1 or $env.NIX_AUTO_RUN_INTERACTIVE == 1 {
    null
  } else {
    let result = ^command-not-found $command | complete | get stderr | str trim
    if $result =~ "command not found" {
      null
    } else {
      $result
    }
  }
}
```

That's because `$env.config.hooks.command_not_found` outputs in `Error: nu::shell::external_command` either:
- The closure's output, if it's a string.
- The default output (which suggests built-ins, modules, etc.), if the output is `null`.

If the solution is to ignore, `$env.NIX_AUTO_RUN_INTERACTIVE` can not be checked, since it being checked always depends on `$env.NIX_AUTO_RUN`, and the latter is the cause of the breakages.

I'll convert this pull request to a draft until we can come to some decision.

P.S.: it's a bit weird that `command-not-found.pl` doesn't discern some of its error codes and that it outputs everything to `stderr`, but that's outside the scope for now.
