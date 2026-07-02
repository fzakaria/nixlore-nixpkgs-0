From: "BohdanTkachenko" <BohdanTkachenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-desktop: init at 4.4212.0
Date: Thu, 02 Jul 2026 02:49:14 +0000
Message-ID: <537215.c4861735055@nixpkgs.nixlore.dev>
In-Reply-To: <537215@nixpkgs.nixlore.dev>
References: <537215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537215#issuecomment-4861735055
X-GitHub-Login: BohdanTkachenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Cowork/agent mode needs an FHS runtime for the CLI it downloads**

The package works well — plain chat and Cowork's **full VM sandbox** both run fine. But when Cowork/agent mode runs Claude Code **locally on the host** (not in the full VM sandbox), it fails:
```
Claude Code process exited with code 127
[HostLoop] cli.js stderr: Could not start dynamically linked executable:
  ~/.config/Claude/claude-code/<version>/claude
```
**Cause:** Claude Desktop doesn't use a `claude` from `PATH`. At runtime it self-downloads its own Claude Code CLI to `~/.config/Claude/claude-code/<version>/claude` and execs it by absolute path. That's a stock generic-Linux binary (interpreter `/lib64/ld-linux-x86-64.so.2`), which resolves to `stub-ld` by default → prints "cannot run dynamically linked executables" and exits (127). Since the CLI is fetched at runtime, the derivation's `autoPatchelfHook` never sees it, so packaging alone can't fix it. It only needs glibc:
```
$ patchelf --print-needed ~/.config/Claude/claude-code/<version>/claude
librt.so.1  libc.so.6  ld-linux-x86-64.so.2  libpthread.so.0  libdl.so.2  libm.so.6
```
**Suggested fix — wrap in `buildFHSEnv` by default** (not an opt-in `.fhs` variant). Unlike `vscode`, where FHS only matters for third-party extensions and base editing works fine, here the downloaded CLI backs a **core, advertised feature** (Cowork/agent), so the plain package is broken for it out of the box. Defaulting to the FHS wrap fixes that with no user config; the unwrapped derivation can still be exposed via `passthru.unwrapped` for anyone who wants it.

One important gotcha: Cowork's full VM sandbox launches the bundled QEMU *inside* the FHS sandbox, so the virtualization device nodes must be passed through:
```nix
extraBwrapArgs = [
  "--dev-bind-try" "/dev/kvm" "/dev/kvm"
  "--dev-bind-try" "/dev/vhost-vsock" "/dev/vhost-vsock"
  "--dev-bind-try" "/dev/vhost-net" "/dev/vhost-net"
  "--dev-bind-try" "/dev/net/tun" "/dev/net/tun"
];
```
With that, both Cowork-local and the full VM sandbox work (verified on 26.05). Tradeoff to note: FHS-by-default adds the bwrap layer and the device passthrough widens the sandbox slightly — but given it's core functionality, that seems the right default.
