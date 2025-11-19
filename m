From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] podman-desktop: 1.22.1 -> 1.23.1, update fetcherVersion
Date: Wed, 19 Nov 2025 03:40:09 +0000
Message-ID: <463074.c3550565409@nixpkgs.nixlore.dev>
In-Reply-To: <463074@nixpkgs.nixlore.dev>
References: <463074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463074#issuecomment-3550565409
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Linux the app also crashes on startup:

```
$ ./result/bin/podman-desktop
(node:1184139) [DEP0040] DeprecationWarning: The `punycode` module is deprecated. Please use a userland alternative instead.
(Use `electron --trace-deprecation ...` to show where the warning was created)
zsh: trace trap (core dumped)  ./result/bin/podman-desktop
```

```
$ coredumpctl dump
           PID: 1183561 (electron)
           UID: 1000 (ihrachyshka)
           GID: 998 (ihrachyshka)
        Signal: 5 (TRAP)
     Timestamp: Tue 2025-11-18 22:35:26 EST (1min 5s ago)
  Command Line: /nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron/nix/store/f9h7zhwdnsaf2x9638slva9l1d6bjfy7-podman-desktop-1.23.1/share/lib/podman-desktop/resources/app.asar
    Executable: /nix/store/bzpa6q5dx774xhjldf0dh34zddszhq9g-electron-unwrapped-39.2.0/libexec/electron/electron
 Control Group: /user.slice/user-1000.slice/user@1000.service/kitty-2055366-0.scope
          Unit: user@1000.service
     User Unit: kitty-2055366-0.scope
         Slice: user-1000.slice
     Owner UID: 1000 (ihrachyshka)
       Boot ID: 2aad60f3e5cd431084070dae17c78052
    Machine ID: 2ed4fd4556c74d1b974cc7a4225496b8
      Hostname: frame
       Storage: /var/lib/systemd/coredump/core.electron.1000.2aad60f3e5cd431084070dae17c78052.1183561.1763523326000000.zst (truncated)
  Size on Disk: 43.2M
       Message: Process 1183561 (electron) of user 1000 dumped core.

                Stack trace of thread 1183561:
                #0  0x0000557fea4c69f6 n/a (n/a + 0x0)
                ELF object binary architecture: AMD x86-64
Refusing to dump core to tty (use shell redirection or specify --output).
-- Notice: 1 systemd-coredump@.service unit is running, output may be incomplete.
```

I don't have debug symbols installed but I'd assume the trace will be similar to Darwin's.
