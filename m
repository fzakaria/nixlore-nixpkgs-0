From: "EnovaMaker" <EnovaMaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xautolock: use escapeShellArg for ExecStart arguments
Date: Mon, 31 Aug 2026 17:20:53 +0000
Message-ID: <558461.c5481910927@nixpkgs.nixlore.dev>
In-Reply-To: <558461@nixpkgs.nixlore.dev>
References: <558461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558461#issuecomment-5481910927
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reviewed by reading `nixos/modules/services/x11/xautolock.nix`. I did not run a package build: the module produces no derivation of its own, and the flake
  checks available exercise NixOS evaluation generally rather than this module.

  The change is a real improvement — `-locker '${cfg.locker}'` breaks outright on any value containing a single quote, and `escapeShellArg` fixes the common
  cases.

  question (non-blocking): would `utils.escapeSystemdExecArgs` be a better fit here? `ExecStart` is assembled with `concatStringsSep " "` into a single
  string, so systemd parses it with its own quoting rules rather than a shell, and `escapeShellArg` emits POSIX *shell* quoting. The two agree on simple
  values but not on all:

  ```
  escapeShellArg "/bin/slock"  ->  '/bin/slock'    fine either way
  escapeShellArg "lock'er"     ->  'lock'\''er'    shell idiom
  ```

  The second relies on a shell concatenating adjacent quoted segments around `\'`. I haven't tested whether systemd's parser treats that identically, so I'm
  asking rather than asserting.

  `nixos/lib/utils.nix` defines `escapeSystemdExecArgs` for this case, and modules including `gpsd`, `glances`, `pgscv` and `rtkit` already use it via the
  `utils` module argument. It takes a list, which would also let the surrounding `"-time ${toString cfg.time}"` strings become separate arguments rather
  than relying on the join.

  Either way this PR is better than what's there now — the question is whether it goes far enough, not an objection to it.

  Disclosure: this comment was drafted with LLM assistance (Claude, via Claude Code). I read the module, checked `escapeShellArg`'s output and located
  `escapeSystemdExecArgs` myself; the systemd-parsing question is one I'm raising, not one I've resolved.
