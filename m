From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unpackerr: init module
Date: Thu, 28 May 2026 06:03:07 +0000
Message-ID: <509954.r4376914959@nixpkgs.nixlore.dev>
In-Reply-To: <509954@nixpkgs.nixlore.dev>
References: <509954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509954#pullrequestreview-4376914959
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overall this looks pretty solid. Thanks for taking this on! I was just today hoping to add unpackerr to my system when I found this.

Most of my suggestions are inline. The one larger thing is the config-file handling.

I think the `tmpfiles` + `restartTriggers` + `StateDirectory` machinery should be cut completely. Pointing `--config` at the generated store path collapses all three and is a clear simplification:

- the `tmpfiles` `L+` link goes away: just pass `configFile`
- `restartTriggers` becomes redundant: with a store path in `ExecStart`, `switch-to-configuration` already handles this
- `StateDirectory` is unnecessary: I traced every `os.*`/`exec.*` call in unpackerr and nothing is ever written to it. All I/O stays in the user configured `folder`/`extract_path`/servarr paths.

On the stated rationale for the symlink ("No way for `unpackerr` to mess with it that way!"), I went and checked, and unpackerr never mutates the config, only reads it. There is a single `os.Create` call, which is unreachable on Linux (the Linux config-search list has no default path, and the create branch only fires when that default is non-empty).

But even granting that concern, I'm genuinely confused as to how the `tmpfiles` addresses it at all. The `L+` link targets a read-only store, so it can't accommodate a mutable config either way. If anything, it makes the "messed with" surface objectively *worse*, because the symlink lives in a writable `StateDirectory`. So something could conceivably `unlink` it and drop a real file in its place.

So please correct me if I am wrong, but this scheme seems to me to add moving parts + a superfluous writable artifact, while buying nothing over a direct store path.

Separately and much more weakly: `environmentFiles` is redundant, since unpackerr already has a native file-secret mechanism via the `filepath:` prefix on any config option. My opinion would be to drop the option to reduce the (admittedly minuscule) maintenance burden and to let users just add environment files to the systemd service unit directly if they still want the flexibility. But it's not a strong opinion in any way.
