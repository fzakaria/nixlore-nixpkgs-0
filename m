From: "ravi-arnan" <ravi-arnan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xautolock: use escapeShellArg for ExecStart arguments
Date: Tue, 01 Sep 2026 03:41:05 +0000
Message-ID: <558461.c5488556958@nixpkgs.nixlore.dev>
In-Reply-To: <558461@nixpkgs.nixlore.dev>
References: <558461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558461#issuecomment-5488556958
X-GitHub-Login: ravi-arnan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch, you're right that `escapeSystemdExecArgs` is the more correct fit here.

`ExecStart` is parsed by systemd's own exec-line parser, not a POSIX shell. `escapeShellArg` emits shell quoting (`'...'` with `'\''` for embedded quotes), which happens to agree with systemd on simple paths but diverges on values containing special characters. `escapeSystemdExecArgs` uses `toJSON`-based escaping plus `%`/`$` escaping, which is what systemd actually expects.

Beyond correctness, switching to `escapeSystemdExecArgs` would also clean up the surrounding structure: right now `-time ${toString cfg.time}`, `-locker ${escapeShellArg cfg.locker}`, etc. are each assembled as `"-flag ${value}"` fragments and joined with `concatStringsSep " "`. With `escapeSystemdExecArgs` the whole `ExecStart` could be a single list passed to the function, letting it handle quoting uniformly.

This would require adding `utils` to the module arguments (currently `{ config, lib, pkgs, ... }:`). Modules like `gpsd`, `glances`, `pgscv` and `rtkit` already do this.

I've updated the PR accordingly: the module now takes `utils` as an argument, `ExecStart` is a flat list to `escapeSystemdExecArgs`, and flag-value pairs are split into separate list elements. Evaluated the escape output to confirm correctness for simple paths, embedded single quotes, and `%` characters.
