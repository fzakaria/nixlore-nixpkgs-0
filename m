From: "BohdanTkachenko" <BohdanTkachenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] antigravity: rename to antigravity-ide; 1.23.2 -> 2.1.1
Date: Fri, 29 May 2026 04:28:26 +0000
Message-ID: <522168.c4570569778@nixpkgs.nixlore.dev>
In-Reply-To: <522168@nixpkgs.nixlore.dev>
References: <522168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522168#issuecomment-4570569778
X-GitHub-Login: BohdanTkachenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave the PR a try and hit a problem with the agent, but I think I've found the fix (using Antigravity itself) — sharing in case it's useful.

`language_server_linux_x64` (the agent backend) re-execs itself inside Antigravity's own `nsjail` at runtime. The jail spins up a fresh mount namespace and bind-mounts only host `/lib`, `/lib64`, `/usr`, `/bin` plus every directory on `$PATH` — nothing else from the store. The `autoPatchelfHook`'d interpreter is a `/nix/store` glibc path that's on none of those, so it dies with:

```
execve('…/language_server_linux_x64'): No such file or directory
```

and once that's past, the agent's shell-outs fail identically: `exec: "bash": executable file not found in $PATH`.

With the current FHS-based packaging the agent can't run anything; every command tool call comes back as:

```
error executing cascade step: CORTEX_STEP_TYPE_RUN_COMMAND: read unix @ -> @: recvmsg: connection reset by peer
… failed to check terminal shell support: internal: internal error
```

which is the user-facing face of the `execve` crash above. FHS doesn't fix it because the crashing binary runs *inside* the nested nsjail, whose mount set is fixed (host `/lib`/`/lib64` + `$PATH` dirs) and which the FHS wrapper doesn't extend into — `targetPkgs` and the FHS `/usr`/`/lib` never reach the sandboxed process. FHS can't even help indirectly: the patched interpreter is a store path, and FHS doesn't put store paths on `$PATH`. Since `$PATH` is the only thing the jail picks up from the environment, that's where the fix has to land.

Putting `/nix/store` on `$PATH` bind-mounts the whole store into the jail, so the interpreter and every tool/lib resolve with no per-binary patching:

```nix
.overrideAttrs (oldAttrs: {
  preFixup = (oldAttrs.preFixup or "") + ''
    gappsWrapperArgs+=( --prefix PATH : "/nix/store" )
  '';
})
```

Verified: the agent starts and its terminal runs arbitrary tools (git, jj, nix, …).

*P.S.* FYI the same issue affects antigravity-hub. The fix is also the same - https://github.com/NixOS/nixpkgs/pull/524225/changes/7b88d0ff0614b0e91c1b56c17297ee9ac75be84c
