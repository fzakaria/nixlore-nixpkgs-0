From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mpv-unwrapped versionCheckHook fails (darwin)
Date: Fri, 19 Dec 2025 02:27:36 +0000
Message-ID: <471058.c3673217157@nixpkgs.nixlore.dev>
In-Reply-To: <471058@nixpkgs.nixlore.dev>
References: <471058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471058#issuecomment-3673217157
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drilling down on the sandbox issues, here are the `deny`s:

```
$ log stream --info --debug --predicate '(sender == "Sandbox") && (composedMessage MATCHES "^Sandbox: mpv.*deny.*")'
Filtering the log data using "sender == "Sandbox" AND composedMessage MATCHES "^Sandbox: mpv.*deny.*""
Timestamp                       Thread     Type        Activity             PID    TTL
2025-12-18 17:37:08.246976-0700 0x59d443   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14376) deny(1) mach-lookup com.apple.system.notification_center
2025-12-18 17:37:08.247321-0700 0x59baa9   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14376) deny(1) mach-lookup com.apple.logd
2025-12-18 17:37:08.247411-0700 0x59baa9   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14376) deny(1) mach-lookup com.apple.diagnosticd
2025-12-18 17:37:08.262810-0700 0x59baa9   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14376) deny(1) mach-lookup com.apple.pasteboard.1
2025-12-18 17:37:08.262843-0700 0x59d443   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14376) deny(1) mach-lookup com.apple.diagnosticd
2025-12-18 17:37:08.263112-0700 0x59d443   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14376) deny(1) mach-lookup com.apple.distributed_notifications@1v3
2025-12-18 17:37:08.263146-0700 0x59baa9   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14376) deny(1) mach-lookup com.apple.diagnosticd
2025-12-18 17:37:08.267875-0700 0x59d443   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14376) deny(1) mach-lookup com.apple.tccd.system
2025-12-18 17:37:08.267907-0700 0x59baa9   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14376) deny(1) mach-lookup com.apple.diagnosticd
2025-12-18 17:37:08.268083-0700 0x59d443   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14376) deny(1) mach-lookup com.apple.tccd.system
2025-12-18 17:37:08.268113-0700 0x59baa9   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14376) deny(1) mach-lookup com.apple.diagnosticd
2025-12-18 17:37:08.268303-0700 0x59baa9   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14376) deny(1) mach-lookup com.apple.windowserver.active
2025-12-18 17:37:08.268335-0700 0x59baa9   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14376) deny(1) mach-lookup com.apple.diagnosticd
2025-12-18 17:37:08.268436-0700 0x59baa9   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14376) deny(1) mach-lookup com.apple.windowserver.active
2025-12-18 17:37:08.268462-0700 0x59baa9   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14376) deny(1) mach-lookup com.apple.diagnosticd
2025-12-18 17:37:08.269243-0700 0x59d443   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14376) deny(1) mach-lookup com.apple.CoreServices.coreservicesd
2025-12-18 17:37:08.269315-0700 0x59d443   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14376) deny(1) mach-lookup com.apple.diagnosticd
2025-12-18 17:37:08.269973-0700 0x59baa9   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14376) deny(1) mach-lookup com.apple.DiskArbitration.diskarbitrationd
2025-12-18 17:37:08.275843-0700 0x59d443   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14376) deny(1) mach-lookup com.apple.diagnosticd
2025-12-18 17:37:08.276837-0700 0x5a2924   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14376) deny(1) file-issue-extension target:/nix/store/0d1f4drwi4ikcmgjwn9asral2a4cbf3m-mpv-0.40.0/Applications/mpv.app extension-class:com.apple.app-sandbox.read
2025-12-18 17:37:08.276857-0700 0x59baa9   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14376) deny(1) mach-lookup com.apple.diagnosticd
2025-12-18 17:37:08.277486-0700 0x59d443   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14376) deny(1) mach-lookup com.apple.coreservices.launchservicesd
2025-12-18 17:37:08.277522-0700 0x59baa9   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14376) deny(1) mach-lookup com.apple.diagnosticd
2025-12-18 17:37:08.278401-0700 0x59baa9   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14376) deny(1) mach-lookup com.apple.analyticsd
2025-12-18 17:37:08.278432-0700 0x59d443   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14376) deny(1) mach-lookup com.apple.diagnosticd
2025-12-18 17:37:08.279642-0700 0x59d443   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14376) deny(1) mach-lookup com.apple.lsd.mapdb
2025-12-18 17:37:08.279660-0700 0x59d443   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14376) deny(1) mach-lookup com.apple.diagnosticd
2025-12-18 17:37:08.326797-0700 0x59baa9   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14381) deny(1) mach-lookup com.apple.system.notification_center
2025-12-18 17:37:08.327181-0700 0x59d443   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14381) deny(1) mach-lookup com.apple.logd
2025-12-18 17:37:08.327301-0700 0x59d443   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14381) deny(1) mach-lookup com.apple.diagnosticd
2025-12-18 17:37:08.334398-0700 0x59d443   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14381) deny(1) mach-lookup com.apple.pasteboard.1
2025-12-18 17:37:08.334438-0700 0x59baa9   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14381) deny(1) mach-lookup com.apple.diagnosticd
2025-12-18 17:37:08.334745-0700 0x59baa9   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14381) deny(1) mach-lookup com.apple.distributed_notifications@1v3
2025-12-18 17:37:08.334785-0700 0x59d443   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14381) deny(1) mach-lookup com.apple.diagnosticd
2025-12-18 17:37:08.340077-0700 0x59d443   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14381) deny(1) mach-lookup com.apple.tccd.system
2025-12-18 17:37:08.340110-0700 0x59baa9   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14381) deny(1) mach-lookup com.apple.diagnosticd
2025-12-18 17:37:08.340292-0700 0x59baa9   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14381) deny(1) mach-lookup com.apple.tccd.system
2025-12-18 17:37:08.340327-0700 0x59baa9   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14381) deny(1) mach-lookup com.apple.diagnosticd
2025-12-18 17:37:08.340525-0700 0x59d443   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14381) deny(1) mach-lookup com.apple.windowserver.active
2025-12-18 17:37:08.340554-0700 0x59d443   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14381) deny(1) mach-lookup com.apple.diagnosticd
2025-12-18 17:37:08.340684-0700 0x59baa9   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14381) deny(1) mach-lookup com.apple.windowserver.active
2025-12-18 17:37:08.340716-0700 0x59d443   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14381) deny(1) mach-lookup com.apple.diagnosticd
2025-12-18 17:37:08.341654-0700 0x59d443   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14381) deny(1) mach-lookup com.apple.CoreServices.coreservicesd
2025-12-18 17:37:08.341753-0700 0x59d443   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14381) deny(1) mach-lookup com.apple.diagnosticd
2025-12-18 17:37:08.342466-0700 0x59d443   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14381) deny(1) mach-lookup com.apple.DiskArbitration.diskarbitrationd
2025-12-18 17:37:08.348738-0700 0x59d443   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14381) deny(1) mach-lookup com.apple.diagnosticd
2025-12-18 17:37:08.349557-0700 0x5a2931   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14381) deny(1) file-issue-extension target:/nix/store/0d1f4drwi4ikcmgjwn9asral2a4cbf3m-mpv-0.40.0/Applications/mpv.app extension-class:com.apple.app-sandbox.read
2025-12-18 17:37:08.349577-0700 0x59d443   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14381) deny(1) mach-lookup com.apple.diagnosticd
2025-12-18 17:37:08.350271-0700 0x59d443   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14381) deny(1) mach-lookup com.apple.coreservices.launchservicesd
2025-12-18 17:37:08.350310-0700 0x59baa9   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14381) deny(1) mach-lookup com.apple.diagnosticd
2025-12-18 17:37:08.351180-0700 0x59baa9   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14381) deny(1) mach-lookup com.apple.analyticsd
2025-12-18 17:37:08.351214-0700 0x59d443   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14381) deny(1) mach-lookup com.apple.diagnosticd
2025-12-18 17:37:08.352421-0700 0x59baa9   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14381) deny(1) mach-lookup com.apple.lsd.mapdb
2025-12-18 17:37:08.352439-0700 0x59baa9   Error       0x0                  0      0    kernel: (Sandbox) Sandbox: mpv(14381) deny(1) mach-lookup com.apple.diagnosticd
```

No expert here, but it seems like the `file-issue-extension` lines might suggest an attempt at an out-of-sandbox read. Not sure how to figure out what file (without going through the source line by line).
