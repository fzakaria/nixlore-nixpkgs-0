From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gitea: use systemd-notify, use watchdog
Date: Sun, 07 Sep 2025 22:52:46 +0000
Message-ID: <440644.rc2328878465@nixpkgs.nixlore.dev>
In-Reply-To: <440644.patch.e3a7138a821a@nixpkgs.nixlore.dev>
References: <440644@nixpkgs.nixlore.dev> <440644.patch.e3a7138a821a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440644#discussion_r2328878465
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -890,12 +890,13 @@ in
> [...]
> -        Type = "simple";
> +        Type = "notify";
>          User = cfg.user;
>          Group = cfg.group;
>          WorkingDirectory = cfg.stateDir;
>          ExecStart = "${exe} web --pid /run/gitea/gitea.pid";
>          Restart = "always";
> +        WatchdogSec = 30;

Can we somehow exclude the start from the 30 seconds?


For me the first deployment under some load failed like this:

```
Sep 08 00:45:11 hydrogen systemd[1]: gitea.service: Control process exited, code=exited, status=1/FAILURE
Sep 08 00:45:11 hydrogen systemd[1]: gitea.service: Failed with result 'exit-code'.
Sep 08 00:45:11 hydrogen systemd[1]: Failed to start gitea.
Sep 08 00:45:11 hydrogen systemd[1]: gitea.service: Consumed 7.288s CPU time, 71.6M memory peak, 164.1M read from disk, 3.5K incoming IP traffic, 2.5K outgoing IP traffic.
Sep 08 00:45:11 hydrogen systemd[1]: gitea.service: Scheduled restart job, restart counter is at 1.
Sep 08 00:45:11 hydrogen systemd[1]: Starting gitea...
Sep 08 00:45:12 hydrogen gitea-pre-start[627181]: 2025/09/08 00:45:12 cmd/migrate.go:33:runMigrate() [I] AppPath: /nix/store/jzlhsm8mqcyz6igskfjhkmj7axcv71kg-gitea-1.24.5/bin/gitea
Sep 08 00:45:12 hydrogen gitea-pre-start[627181]: 2025/09/08 00:45:12 cmd/migrate.go:34:runMigrate() [I] AppWorkPath: /var/lib/gitea
Sep 08 00:45:12 hydrogen gitea-pre-start[627181]: 2025/09/08 00:45:12 cmd/migrate.go:35:runMigrate() [I] Custom path: /var/lib/gitea/custom
Sep 08 00:45:12 hydrogen gitea-pre-start[627181]: 2025/09/08 00:45:12 cmd/migrate.go:36:runMigrate() [I] Log path: /var/lib/gitea/log
Sep 08 00:45:12 hydrogen gitea-pre-start[627181]: 2025/09/08 00:45:12 cmd/migrate.go:37:runMigrate() [I] Configuration file: /var/lib/gitea/custom/conf/app.ini
Sep 08 00:45:12 hydrogen gitea-pre-start[627181]: 2025/09/08 00:45:12 .../v2@v2.27.6/command.go:269:(*Command).Run() [I] PING DATABASE postgres
Sep 08 00:45:13 hydrogen gitea-pre-start[627181]: 2025/09/08 00:45:13 .../v2@v2.27.6/command.go:269:(*Command).Run() [W] Table oauth2_application Column confidential_client db default is true, struct default is TRUE
Sep 08 00:45:13 hydrogen gitea-pre-start[627181]: 2025/09/08 00:45:13 .../v2@v2.27.6/command.go:269:(*Command).Run() [W] Table oauth2_application Column skip_secondary_authorization db default is false, struct default is FALSE
Sep 08 00:45:13 hydrogen gitea-pre-start[627181]: 2025/09/08 00:45:13 .../v2@v2.27.6/command.go:269:(*Command).Run() [W] Table session has column created_unix but struct has not related field
Sep 08 00:45:13 hydrogen gitea-pre-start[627181]: 2025/09/08 00:45:13 .../v2@v2.27.6/command.go:269:(*Command).Run() [W] Table system_setting Column version db default is , struct default is 1
Sep 08 00:45:13 hydrogen gitea-pre-start[627181]: 2025/09/08 00:45:13 .../v2@v2.27.6/command.go:269:(*Command).Run() [W] Table email_address Column lower_email db nullable is true, struct nullable is false
Sep 08 00:45:13 hydrogen gitea-pre-start[627181]: 2025/09/08 00:45:13 .../v2@v2.27.6/command.go:269:(*Command).Run() [W] Table user Column max_repo_creation db default is '-1', struct default is -1
Sep 08 00:45:13 hydrogen gitea-pre-start[627181]: 2025/09/08 00:45:13 .../v2@v2.27.6/command.go:269:(*Command).Run() [W] Table user Column keep_activity_private db default is , struct default is false
Sep 08 00:45:13 hydrogen gitea-pre-start[627181]: 2025/09/08 00:45:13 .../v2@v2.27.6/command.go:269:(*Command).Run() [W] Table user Column keep_activity_private db nullable is true, struct nullable is false
Sep 08 00:45:13 hydrogen gitea-pre-start[627181]: 2025/09/08 00:45:13 .../v2@v2.27.6/command.go:269:(*Command).Run() [W] Table project column board_type db type is INTEGER, struct type is BIGINT
Sep 08 00:45:13 hydrogen gitea-pre-start[627181]: 2025/09/08 00:45:13 .../v2@v2.27.6/command.go:269:(*Command).Run() [W] Table project column card_type db type is INTEGER, struct type is BIGINT
Sep 08 00:45:13 hydrogen gitea-pre-start[627181]: 2025/09/08 00:45:13 .../v2@v2.27.6/command.go:269:(*Command).Run() [W] Table project Column card_type db default is 0, struct default is
Sep 08 00:45:13 hydrogen gitea-pre-start[627181]: 2025/09/08 00:45:13 .../v2@v2.27.6/command.go:269:(*Command).Run() [W] Table project Column card_type db nullable is false, struct nullable is true
Sep 08 00:45:13 hydrogen gitea-pre-start[627181]: 2025/09/08 00:45:13 .../v2@v2.27.6/command.go:269:(*Command).Run() [W] Table project column type db type is INTEGER, struct type is BIGINT
Sep 08 00:45:13 hydrogen gitea-pre-start[627181]: 2025/09/08 00:45:13 .../v2@v2.27.6/command.go:269:(*Command).Run() [W] Table label Column archived_unix db default is , struct default is NULL
Sep 08 00:45:13 hydrogen gitea-pre-start[627181]: 2025/09/08 00:45:13 .../v2@v2.27.6/command.go:269:(*Command).Run() [W] Table tracked_time Column time db nullable is true, struct nullable is false
Sep 08 00:45:13 hydrogen gitea-pre-start[627181]: 2025/09/08 00:45:13 .../v2@v2.27.6/command.go:269:(*Command).Run() [W] Table hook_task has column repo_id but struct has not related field
Sep 08 00:45:13 hydrogen gitea-pre-start[627181]: 2025/09/08 00:45:13 .../v2@v2.27.6/command.go:269:(*Command).Run() [W] Table webhook Column is_system_webhook db default is false, struct default is
Sep 08 00:45:13 hydrogen gitea-pre-start[627181]: 2025/09/08 00:45:13 .../v2@v2.27.6/command.go:269:(*Command).Run() [W] Table webhook Column is_system_webhook db nullable is false, struct nullable is true
Sep 08 00:46:41 hydrogen systemd[1]: gitea.service: start-pre operation timed out. Terminating.
Sep 08 00:46:41 hydrogen systemd[1]: gitea.service: Control process exited, code=killed, status=15/TERM
Sep 08 00:48:11 hydrogen systemd[1]: gitea.service: State 'final-sigterm' timed out. Aborting.
Sep 08 00:48:11 hydrogen systemd[1]: gitea.service: Killing process 627375 (.gitea-wrapped) with signal SIGABRT.
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: SIGABRT: abort
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: PC=0x487d23 m=2 sigcode=0
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: goroutine 0 gp=0xc000002c40 m=2 mp=0xc000094808 [idle]:
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.futex(0x6471dc0, 0x80, 0x0, 0x7ff1a60ded30, 0x0, 0x0)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/sys_linux_amd64.s:558 +0x23 fp=0x7ff1a60ded00 sp=0x7ff1a60decf8 pc=0x487d23
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.futexsleep(0x1aded2f03c0b43?, 0xa60ded80?, 0x41b371?)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/os_linux.go:81 +0x9f fp=0x7ff1a60ded50 sp=0x7ff1a60ded00 pc=0x441c7f
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.notetsleep_internal(0x6471dc0, 0xdf8475800)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/lock_futex.go:89 +0xb3 fp=0x7ff1a60ded90 sp=0x7ff1a60ded50 pc=0x41abb3
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.notetsleep(0x1aded2f03c0a61?, 0x7ff100000002?)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/lock_futex.go:112 +0x29 fp=0x7ff1a60dedb0 sp=0x7ff1a60ded90 pc=0x41ace9
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.sysmon()
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/proc.go:6204 +0x1c6 fp=0x7ff1a60dee18 sp=0x7ff1a60dedb0 pc=0x4553e6
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.mstart1()
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/proc.go:1887 +0x93 fp=0x7ff1a60dee40 sp=0x7ff1a60dee18 pc=0x44bb73
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.mstart0()
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/proc.go:1840 +0x75 fp=0x7ff1a60dee70 sp=0x7ff1a60dee40 pc=0x44bab5
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.mstart()
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/asm_amd64.s:395 +0x5 fp=0x7ff1a60dee78 sp=0x7ff1a60dee70 pc=0x483e45
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: goroutine 1 gp=0xc000002380 m=0 mp=0x646f000 [syscall, 2 minutes]:
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: syscall.Syscall6(0x108, 0xffffffffffffff9c, 0xc001498810, 0xffffffffffffff9c, 0xc001498840, 0x0, 0x0)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         syscall/syscall_linux.go:95 +0x39 fp=0xc0011a3068 sp=0xc0011a3008 pc=0x4a49d9
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: syscall.Renameat(0xffffffffffffff9c, {0xc00175cbd0?, 0x0?}, 0xffffffffffffff9c, {0xc00175cba0, 0x23})
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         syscall/zsyscall_linux_amd64.go:1267 +0xd6 fp=0xc0011a30d8 sp=0xc0011a3068 pc=0x4a3516
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: syscall.Rename(...)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         syscall/syscall_linux.go:319
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: os.rename.func1(...)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         os/file_unix.go:47
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: os.ignoringEINTR(...)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         os/file_posix.go:251
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: os.rename({0xc00175cbd0, 0x27}, {0xc00175cba0, 0x23})
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         os/file_unix.go:46 +0x2d2 fp=0xc0011a3158 sp=0xc0011a30d8 pc=0x4d79d2
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: os.Rename(...)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         os/file.go:421
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: code.gitea.io/gitea/modules/util.Rename({0xc00175cbd0, 0x27}, {0xc00175cba0, 0x23})
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         code.gitea.io/gitea/modules/util/remove.go:77 +0x68 fp=0xc0011a31b0 sp=0xc0011a3158 pc=0x6ddd88
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: code.gitea.io/gitea/services/asymkey.rewriteAllPublicKeys({0x40a1b78, 0xc0017780a0})
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         code.gitea.io/gitea/services/asymkey/ssh_key_authorized_keys.go:78 +0x2c9 fp=0xc0011a3308 sp=0xc0011a31b0 pc=0x1d48ea9
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: code.gitea.io/gitea/services/asymkey.RewriteAllPublicKeys.func1()
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         code.gitea.io/gitea/services/asymkey/ssh_key_authorized_keys.go:29 +0x1b fp=0xc0011a3328 sp=0xc0011a3308 pc=0x1d48bbb
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: code.gitea.io/gitea/models/asymkey.WithSSHOpLocker(0x649a840?)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         code.gitea.io/gitea/models/asymkey/ssh_key_authorized_keys.go:49 +0x89 fp=0xc0011a3378 sp=0xc0011a3328 pc=0x157e229
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: code.gitea.io/gitea/services/asymkey.RewriteAllPublicKeys({0x40a1b78?, 0xc0017780a0?})
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         code.gitea.io/gitea/services/asymkey/ssh_key_authorized_keys.go:28 +0x55 fp=0xc0011a33a8 sp=0xc0011a3378 pc=0x1d48b75
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: code.gitea.io/gitea/cmd.runRegenerateKeys(0xc000332c80?)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         code.gitea.io/gitea/cmd/admin_regenerate.go:45 +0x85 fp=0xc0011a33f8 sp=0xc0011a33a8 pc=0x2beb385
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: code.gitea.io/gitea/cmd.prepareSubcommandWithConfig.prepareWorkPathAndCustomConf.func1(0xc000333480)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         code.gitea.io/gitea/cmd/main.go:111 +0x1e3 fp=0xc0011a3498 sp=0xc0011a33f8 pc=0x2bfd183
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: github.com/urfave/cli/v2.(*Command).Run(0x6076bc0, 0xc000333480, {0xc001730010, 0x1, 0x1})
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         github.com/urfave/cli/v2@v2.27.6/command.go:276 +0x7be fp=0xc0011a3708 sp=0xc0011a3498 pc=0x1725c7e
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: github.com/urfave/cli/v2.(*Command).Run(0x6076d20, 0xc000333240, {0xc000427740, 0x2, 0x2})
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         github.com/urfave/cli/v2@v2.27.6/command.go:269 +0xa45 fp=0xc0011a3978 sp=0xc0011a3708 pc=0x1725f05
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: github.com/urfave/cli/v2.(*Command).Run(0x6077820, 0xc000332f80, {0xc00168f7d0, 0x3, 0x3})
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         github.com/urfave/cli/v2@v2.27.6/command.go:269 +0xa45 fp=0xc0011a3be8 sp=0xc0011a3978 pc=0x1725f05
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: github.com/urfave/cli/v2.(*Command).Run(0xc00171e420, 0xc000332cc0, {0xc000050180, 0x4, 0x4})
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         github.com/urfave/cli/v2@v2.27.6/command.go:269 +0xa45 fp=0xc0011a3e58 sp=0xc0011a3be8 pc=0x1725f05
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: github.com/urfave/cli/v2.(*App).RunContext(0xc001630600, {0x40a18d8, 0x649a840}, {0xc000050180, 0x4, 0x4})
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         github.com/urfave/cli/v2@v2.27.6/app.go:333 +0x5a5 fp=0xc0011a3eb8 sp=0xc0011a3e58 pc=0x17226c5
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: github.com/urfave/cli/v2.(*App).Run(...)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         github.com/urfave/cli/v2@v2.27.6/app.go:307
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: code.gitea.io/gitea/cmd.RunMainApp(0xc001630600, {0xc000050180?, 0xc0016fc6c0?, 0xc000002380?})
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         code.gitea.io/gitea/cmd/main.go:173 +0x39 fp=0xc0011a3f20 sp=0xc0011a3eb8 pc=0x2bfdc99
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: main.main()
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         code.gitea.io/gitea/main.go:46 +0x79 fp=0xc0011a3f50 sp=0xc0011a3f20 pc=0x2c444d9
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.main()
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/proc.go:283 +0x28b fp=0xc0011a3fe0 sp=0xc0011a3f50 pc=0x44852b
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.goexit({})
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/asm_amd64.s:1700 +0x1 fp=0xc0011a3fe8 sp=0xc0011a3fe0 pc=0x485f01
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: goroutine 2 gp=0xc000002e00 m=nil [force gc (idle), 2 minutes]:
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gopark(0x1aded2eff8cf99?, 0x0?, 0x0?, 0x0?, 0x0?)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/proc.go:435 +0xce fp=0xc00008efa8 sp=0xc00008ef88 pc=0x47ddae
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.goparkunlock(...)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/proc.go:441
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.forcegchelper()
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/proc.go:348 +0xb3 fp=0xc00008efe0 sp=0xc00008efa8 pc=0x448873
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.goexit({})
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/asm_amd64.s:1700 +0x1 fp=0xc00008efe8 sp=0xc00008efe0 pc=0x485f01
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: created by runtime.init.7 in goroutine 1
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/proc.go:336 +0x1a
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: goroutine 3 gp=0xc000003340 m=nil [GC sweep wait]:
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gopark(0x1?, 0x0?, 0x0?, 0x0?, 0x0?)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/proc.go:435 +0xce fp=0xc00008f780 sp=0xc00008f760 pc=0x47ddae
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.goparkunlock(...)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/proc.go:441
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.bgsweep(0xc0000ba000)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/mgcsweep.go:316 +0xdf fp=0xc00008f7c8 sp=0xc00008f780 pc=0x4302ff
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gcenable.gowrap1()
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/mgc.go:204 +0x25 fp=0xc00008f7e0 sp=0xc00008f7c8 pc=0x424765
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.goexit({})
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/asm_amd64.s:1700 +0x1 fp=0xc00008f7e8 sp=0xc00008f7e0 pc=0x485f01
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: created by runtime.gcenable in goroutine 1
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/mgc.go:204 +0x66
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: goroutine 4 gp=0xc000003500 m=nil [GC scavenge wait]:
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gopark(0x10000?, 0x40605e0?, 0x0?, 0x0?, 0x0?)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/proc.go:435 +0xce fp=0xc00008ff78 sp=0xc00008ff58 pc=0x47ddae
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.goparkunlock(...)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/proc.go:441
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.(*scavengerState).park(0x646b5e0)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/mgcscavenge.go:425 +0x49 fp=0xc00008ffa8 sp=0xc00008ff78 pc=0x42dd49
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.bgscavenge(0xc0000ba000)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/mgcscavenge.go:658 +0x59 fp=0xc00008ffc8 sp=0xc00008ffa8 pc=0x42e2d9
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gcenable.gowrap2()
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/mgc.go:205 +0x25 fp=0xc00008ffe0 sp=0xc00008ffc8 pc=0x424705
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.goexit({})
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/asm_amd64.s:1700 +0x1 fp=0xc00008ffe8 sp=0xc00008ffe0 pc=0x485f01
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: created by runtime.gcenable in goroutine 1
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/mgc.go:205 +0xa5
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: goroutine 5 gp=0xc000003dc0 m=nil [finalizer wait, 2 minutes]:
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gopark(0x1b8?, 0xc000002380?, 0x1?, 0x23?, 0xc00008e688?)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/proc.go:435 +0xce fp=0xc00008e630 sp=0xc00008e610 pc=0x47ddae
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.runfinq()
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/mfinal.go:196 +0x107 fp=0xc00008e7e0 sp=0xc00008e630 pc=0x423727
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.goexit({})
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/asm_amd64.s:1700 +0x1 fp=0xc00008e7e8 sp=0xc00008e7e0 pc=0x485f01
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: created by runtime.createfing in goroutine 1
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/mfinal.go:166 +0x3d
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: goroutine 6 gp=0xc000498000 m=nil [GC worker (idle), 2 minutes]:
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gopark(0x1adeb6fcbf2f83?, 0x0?, 0x0?, 0x0?, 0x0?)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/proc.go:435 +0xce fp=0xc000090738 sp=0xc000090718 pc=0x47ddae
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gcBgMarkWorker(0xc00005eb60)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/mgc.go:1423 +0xe9 fp=0xc0000907c8 sp=0xc000090738 pc=0x426bc9
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gcBgMarkStartWorkers.gowrap1()
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/mgc.go:1339 +0x25 fp=0xc0000907e0 sp=0xc0000907c8 pc=0x426aa5
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.goexit({})
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/asm_amd64.s:1700 +0x1 fp=0xc0000907e8 sp=0xc0000907e0 pc=0x485f01
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: created by runtime.gcBgMarkStartWorkers in goroutine 1
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/mgc.go:1339 +0x105
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: goroutine 18 gp=0xc000102700 m=nil [GC worker (idle)]:
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gopark(0x1aded2f034e616?, 0x3?, 0x65?, 0xa0?, 0x0?)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/proc.go:435 +0xce fp=0xc00008a738 sp=0xc00008a718 pc=0x47ddae
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gcBgMarkWorker(0xc00005eb60)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/mgc.go:1423 +0xe9 fp=0xc00008a7c8 sp=0xc00008a738 pc=0x426bc9
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gcBgMarkStartWorkers.gowrap1()
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/mgc.go:1339 +0x25 fp=0xc00008a7e0 sp=0xc00008a7c8 pc=0x426aa5
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.goexit({})
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/asm_amd64.s:1700 +0x1 fp=0xc00008a7e8 sp=0xc00008a7e0 pc=0x485f01
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: created by runtime.gcBgMarkStartWorkers in goroutine 1
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/mgc.go:1339 +0x105
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: goroutine 19 gp=0xc0001028c0 m=nil [GC worker (idle), 2 minutes]:
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gopark(0x1adeb6fcafc3b3?, 0x3?, 0x46?, 0x2a?, 0x0?)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/proc.go:435 +0xce fp=0xc00008af38 sp=0xc00008af18 pc=0x47ddae
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gcBgMarkWorker(0xc00005eb60)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/mgc.go:1423 +0xe9 fp=0xc00008afc8 sp=0xc00008af38 pc=0x426bc9
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gcBgMarkStartWorkers.gowrap1()
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/mgc.go:1339 +0x25 fp=0xc00008afe0 sp=0xc00008afc8 pc=0x426aa5
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.goexit({})
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/asm_amd64.s:1700 +0x1 fp=0xc00008afe8 sp=0xc00008afe0 pc=0x485f01
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: created by runtime.gcBgMarkStartWorkers in goroutine 1
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/mgc.go:1339 +0x105
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: goroutine 7 gp=0xc0004981c0 m=nil [GC worker (idle), 2 minutes]:
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gopark(0x1adeb6fcbef890?, 0x1?, 0xf7?, 0xe9?, 0x0?)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/proc.go:435 +0xce fp=0xc000090f38 sp=0xc000090f18 pc=0x47ddae
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gcBgMarkWorker(0xc00005eb60)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/mgc.go:1423 +0xe9 fp=0xc000090fc8 sp=0xc000090f38 pc=0x426bc9
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gcBgMarkStartWorkers.gowrap1()
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/mgc.go:1339 +0x25 fp=0xc000090fe0 sp=0xc000090fc8 pc=0x426aa5
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.goexit({})
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/asm_amd64.s:1700 +0x1 fp=0xc000090fe8 sp=0xc000090fe0 pc=0x485f01
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: created by runtime.gcBgMarkStartWorkers in goroutine 1
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/mgc.go:1339 +0x105
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: goroutine 8 gp=0xc000498380 m=nil [GC worker (idle), 2 minutes]:
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gopark(0x1adeb6fcbef911?, 0x3?, 0x78?, 0x89?, 0x0?)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/proc.go:435 +0xce fp=0xc000091738 sp=0xc000091718 pc=0x47ddae
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gcBgMarkWorker(0xc00005eb60)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/mgc.go:1423 +0xe9 fp=0xc0000917c8 sp=0xc000091738 pc=0x426bc9
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gcBgMarkStartWorkers.gowrap1()
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/mgc.go:1339 +0x25 fp=0xc0000917e0 sp=0xc0000917c8 pc=0x426aa5
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.goexit({})
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/asm_amd64.s:1700 +0x1 fp=0xc0000917e8 sp=0xc0000917e0 pc=0x485f01
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: created by runtime.gcBgMarkStartWorkers in goroutine 1
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/mgc.go:1339 +0x105
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: goroutine 9 gp=0xc000498540 m=nil [GC worker (idle), 2 minutes]:
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gopark(0x1adeb6fcbef828?, 0x3?, 0x62?, 0x2?, 0x0?)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/proc.go:435 +0xce fp=0xc000091f38 sp=0xc000091f18 pc=0x47ddae
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gcBgMarkWorker(0xc00005eb60)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/mgc.go:1423 +0xe9 fp=0xc000091fc8 sp=0xc000091f38 pc=0x426bc9
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gcBgMarkStartWorkers.gowrap1()
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/mgc.go:1339 +0x25 fp=0xc000091fe0 sp=0xc000091fc8 pc=0x426aa5
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.goexit({})
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/asm_amd64.s:1700 +0x1 fp=0xc000091fe8 sp=0xc000091fe0 pc=0x485f01
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: created by runtime.gcBgMarkStartWorkers in goroutine 1
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/mgc.go:1339 +0x105
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: goroutine 10 gp=0xc000498700 m=nil [GC worker (idle)]:
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gopark(0x1aded2f034eaa6?, 0x3?, 0xf9?, 0x2e?, 0x0?)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/proc.go:435 +0xce fp=0xc00049e738 sp=0xc00049e718 pc=0x47ddae
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gcBgMarkWorker(0xc00005eb60)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/mgc.go:1423 +0xe9 fp=0xc00049e7c8 sp=0xc00049e738 pc=0x426bc9
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gcBgMarkStartWorkers.gowrap1()
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/mgc.go:1339 +0x25 fp=0xc00049e7e0 sp=0xc00049e7c8 pc=0x426aa5
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.goexit({})
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/asm_amd64.s:1700 +0x1 fp=0xc00049e7e8 sp=0xc00049e7e0 pc=0x485f01
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: created by runtime.gcBgMarkStartWorkers in goroutine 1
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/mgc.go:1339 +0x105
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: goroutine 11 gp=0xc0004988c0 m=nil [GC worker (idle), 2 minutes]:
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gopark(0x1adeb6fcbf345f?, 0x3?, 0x3f?, 0x1?, 0x0?)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/proc.go:435 +0xce fp=0xc00049ef38 sp=0xc00049ef18 pc=0x47ddae
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gcBgMarkWorker(0xc00005eb60)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/mgc.go:1423 +0xe9 fp=0xc00049efc8 sp=0xc00049ef38 pc=0x426bc9
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gcBgMarkStartWorkers.gowrap1()
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/mgc.go:1339 +0x25 fp=0xc00049efe0 sp=0xc00049efc8 pc=0x426aa5
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.goexit({})
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/asm_amd64.s:1700 +0x1 fp=0xc00049efe8 sp=0xc00049efe0 pc=0x485f01
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: created by runtime.gcBgMarkStartWorkers in goroutine 1
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/mgc.go:1339 +0x105
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: goroutine 12 gp=0xc000102a80 m=nil [chan receive, 2 minutes]:
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gopark(0xc001147cc0?, 0xc001598cf0?, 0x60?, 0x17?, 0x5a9fc8?)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/proc.go:435 +0xce fp=0xc0004a1718 sp=0xc0004a16f8 pc=0x47ddae
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.chanrecv(0xc00120b1f0, 0x0, 0x1)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/chan.go:664 +0x445 fp=0xc0004a1790 sp=0xc0004a1718 pc=0x4155e5
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.chanrecv1(0x0?, 0x0?)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/chan.go:506 +0x12 fp=0xc0004a17b8 sp=0xc0004a1790 pc=0x415172
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.unique_runtime_registerUniqueMapCleanup.func2(...)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/mgc.go:1797
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.unique_runtime_registerUniqueMapCleanup.gowrap1()
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/mgc.go:1800 +0x2f fp=0xc0004a17e0 sp=0xc0004a17b8 pc=0x4278af
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.goexit({})
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/asm_amd64.s:1700 +0x1 fp=0xc0004a17e8 sp=0xc0004a17e0 pc=0x485f01
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: created by unique.runtime_registerUniqueMapCleanup in goroutine 1
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/mgc.go:1795 +0x79
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: goroutine 52 gp=0xc000103340 m=nil [select, 2 minutes]:
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gopark(0xc00049ce68?, 0x2?, 0x40?, 0xcc?, 0xc00049cdf4?)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/proc.go:435 +0xce fp=0xc00156dc00 sp=0xc00156dbe0 pc=0x47ddae
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.selectgo(0xc00156de68, 0xc00049cdf0, 0x0?, 0x0, 0x0?, 0x1)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/select.go:351 +0x837 fp=0xc00156dd38 sp=0xc00156dc00 pc=0x45add7
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: code.gitea.io/gitea/modules/log.(*EventWriterBaseImpl).Run(0xc0002630e0, {0x40a2b28, 0xc000409bc0})
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         code.gitea.io/gitea/modules/log/event_writer_base.go:81 +0x279 fp=0xc00156df70 sp=0xc00156dd38 pc=0x79dab9
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: code.gitea.io/gitea/modules/log.eventWriterStartGo.func1()
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         code.gitea.io/gitea/modules/log/event_writer_base.go:157 +0xa5 fp=0xc00156dfe0 sp=0xc00156df70 pc=0x79e3c5
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.goexit({})
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/asm_amd64.s:1700 +0x1 fp=0xc00156dfe8 sp=0xc00156dfe0 pc=0x485f01
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: created by code.gitea.io/gitea/modules/log.eventWriterStartGo in goroutine 1
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         code.gitea.io/gitea/modules/log/event_writer_base.go:153 +0x191
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: goroutine 14 gp=0xc000103500 m=nil [select, 2 minutes]:
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gopark(0xc00008b798?, 0x2?, 0x0?, 0x0?, 0xc00008b794?)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/proc.go:435 +0xce fp=0xc00008b628 sp=0xc00008b608 pc=0x47ddae
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.selectgo(0xc00008b798, 0xc00008b790, 0x0?, 0x0, 0x0?, 0x1)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/select.go:351 +0x837 fp=0xc00008b760 sp=0xc00008b628 pc=0x45add7
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: github.com/blevesearch/bleve_index_api.AnalysisWorker(...)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         github.com/blevesearch/bleve_index_api@v1.2.8/analysis.go:46
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: github.com/blevesearch/bleve_index_api.NewAnalysisQueue.gowrap1()
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         github.com/blevesearch/bleve_index_api@v1.2.8/analysis.go:38 +0x8e fp=0xc00008b7e0 sp=0xc00008b760 pc=0x188f68e
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.goexit({})
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/asm_amd64.s:1700 +0x1 fp=0xc00008b7e8 sp=0xc00008b7e0 pc=0x485f01
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: created by github.com/blevesearch/bleve_index_api.NewAnalysisQueue in goroutine 1
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         github.com/blevesearch/bleve_index_api@v1.2.8/analysis.go:38 +0xa5
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: goroutine 15 gp=0xc0001036c0 m=nil [select, 2 minutes]:
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gopark(0xc00008bf98?, 0x2?, 0x0?, 0x0?, 0xc00008bf94?)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/proc.go:435 +0xce fp=0xc00008be28 sp=0xc00008be08 pc=0x47ddae
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.selectgo(0xc00008bf98, 0xc00008bf90, 0x0?, 0x0, 0x0?, 0x1)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/select.go:351 +0x837 fp=0xc00008bf60 sp=0xc00008be28 pc=0x45add7
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: github.com/blevesearch/bleve_index_api.AnalysisWorker(...)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         github.com/blevesearch/bleve_index_api@v1.2.8/analysis.go:46
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: github.com/blevesearch/bleve_index_api.NewAnalysisQueue.gowrap1()
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         github.com/blevesearch/bleve_index_api@v1.2.8/analysis.go:38 +0x8e fp=0xc00008bfe0 sp=0xc00008bf60 pc=0x188f68e
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.goexit({})
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/asm_amd64.s:1700 +0x1 fp=0xc00008bfe8 sp=0xc00008bfe0 pc=0x485f01
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: created by github.com/blevesearch/bleve_index_api.NewAnalysisQueue in goroutine 1
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         github.com/blevesearch/bleve_index_api@v1.2.8/analysis.go:38 +0xa5
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: goroutine 16 gp=0xc000103880 m=nil [select, 2 minutes]:
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gopark(0xc00008c798?, 0x2?, 0x0?, 0x0?, 0xc00008c794?)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/proc.go:435 +0xce fp=0xc00008c628 sp=0xc00008c608 pc=0x47ddae
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.selectgo(0xc00008c798, 0xc00008c790, 0x0?, 0x0, 0x0?, 0x1)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/select.go:351 +0x837 fp=0xc00008c760 sp=0xc00008c628 pc=0x45add7
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: github.com/blevesearch/bleve_index_api.AnalysisWorker(...)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         github.com/blevesearch/bleve_index_api@v1.2.8/analysis.go:46
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: github.com/blevesearch/bleve_index_api.NewAnalysisQueue.gowrap1()
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         github.com/blevesearch/bleve_index_api@v1.2.8/analysis.go:38 +0x8e fp=0xc00008c7e0 sp=0xc00008c760 pc=0x188f68e
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.goexit({})
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/asm_amd64.s:1700 +0x1 fp=0xc00008c7e8 sp=0xc00008c7e0 pc=0x485f01
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: created by github.com/blevesearch/bleve_index_api.NewAnalysisQueue in goroutine 1
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         github.com/blevesearch/bleve_index_api@v1.2.8/analysis.go:38 +0xa5
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: goroutine 34 gp=0xc000103a40 m=nil [select, 2 minutes]:
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gopark(0xc00008cf98?, 0x2?, 0x0?, 0x0?, 0xc00008cf94?)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/proc.go:435 +0xce fp=0xc00008ce28 sp=0xc00008ce08 pc=0x47ddae
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.selectgo(0xc00008cf98, 0xc00008cf90, 0x0?, 0x0, 0x0?, 0x1)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/select.go:351 +0x837 fp=0xc00008cf60 sp=0xc00008ce28 pc=0x45add7
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: github.com/blevesearch/bleve_index_api.AnalysisWorker(...)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         github.com/blevesearch/bleve_index_api@v1.2.8/analysis.go:46
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: github.com/blevesearch/bleve_index_api.NewAnalysisQueue.gowrap1()
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         github.com/blevesearch/bleve_index_api@v1.2.8/analysis.go:38 +0x8e fp=0xc00008cfe0 sp=0xc00008cf60 pc=0x188f68e
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.goexit({})
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/asm_amd64.s:1700 +0x1 fp=0xc00008cfe8 sp=0xc00008cfe0 pc=0x485f01
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: created by github.com/blevesearch/bleve_index_api.NewAnalysisQueue in goroutine 1
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         github.com/blevesearch/bleve_index_api@v1.2.8/analysis.go:38 +0xa5
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: goroutine 53 gp=0xc000503180 m=nil [runnable]:
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gopark(0xc00049d790?, 0x2?, 0x90?, 0xf4?, 0xc00049d76c?)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/proc.go:435 +0xce fp=0xc00049d600 sp=0xc00049d5e0 pc=0x47ddae
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.selectgo(0xc00049d790, 0xc00049d768, 0x2?, 0x0, 0x0?, 0x1)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/select.go:351 +0x837 fp=0xc00049d738 sp=0xc00049d600 pc=0x45add7
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: code.gitea.io/gitea/cmd.installSignals.func1()
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         code.gitea.io/gitea/cmd/cmd.go:87 +0xd8 fp=0xc00049d7e0 sp=0xc00049d738 pc=0x2bef3d8
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.goexit({})
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/asm_amd64.s:1700 +0x1 fp=0xc00049d7e8 sp=0xc00049d7e0 pc=0x485f01
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: created by code.gitea.io/gitea/cmd.installSignals in goroutine 1
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         code.gitea.io/gitea/cmd/cmd.go:78 +0x91
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: goroutine 54 gp=0xc000503340 m=nil [select, 2 minutes]:
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gopark(0xc00049de68?, 0x2?, 0x40?, 0xdc?, 0xc00049ddf4?)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/proc.go:435 +0xce fp=0xc0000a4c00 sp=0xc0000a4be0 pc=0x47ddae
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.selectgo(0xc0000a4e68, 0xc00049ddf0, 0x0?, 0x0, 0x0?, 0x1)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/select.go:351 +0x837 fp=0xc0000a4d38 sp=0xc0000a4c00 pc=0x45add7
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: code.gitea.io/gitea/modules/log.(*EventWriterBaseImpl).Run(0xc000263a40, {0x40a2b28, 0xc000461520})
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         code.gitea.io/gitea/modules/log/event_writer_base.go:81 +0x279 fp=0xc0000a4f70 sp=0xc0000a4d38 pc=0x79dab9
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: code.gitea.io/gitea/modules/log.eventWriterStartGo.func1()
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         code.gitea.io/gitea/modules/log/event_writer_base.go:157 +0xa5 fp=0xc0000a4fe0 sp=0xc0000a4f70 pc=0x79e3c5
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.goexit({})
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/asm_amd64.s:1700 +0x1 fp=0xc0000a4fe8 sp=0xc0000a4fe0 pc=0x485f01
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: created by code.gitea.io/gitea/modules/log.eventWriterStartGo in goroutine 1
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         code.gitea.io/gitea/modules/log/event_writer_base.go:153 +0x191
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: goroutine 55 gp=0xc000503500 m=nil [select, 2 minutes]:
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gopark(0xc00049f788?, 0x2?, 0x0?, 0x0?, 0xc00049f784?)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/proc.go:435 +0xce fp=0xc00049f618 sp=0xc00049f5f8 pc=0x47ddae
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.selectgo(0xc00049f788, 0xc00049f780, 0x0?, 0x0, 0x0?, 0x1)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/select.go:351 +0x837 fp=0xc00049f750 sp=0xc00049f618 pc=0x45add7
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: database/sql.(*DB).connectionOpener(0xc001743450, {0x40a1b78, 0xc0017781e0})
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         database/sql/sql.go:1261 +0x87 fp=0xc00049f7b8 sp=0xc00049f750 pc=0x7c3c67
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: database/sql.OpenDB.gowrap1()
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         database/sql/sql.go:841 +0x28 fp=0xc00049f7e0 sp=0xc00049f7b8 pc=0x7c1fe8
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.goexit({})
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/asm_amd64.s:1700 +0x1 fp=0xc00049f7e8 sp=0xc00049f7e0 pc=0x485f01
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: created by database/sql.OpenDB in goroutine 1
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         database/sql/sql.go:841 +0x130
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: goroutine 37 gp=0xc000103dc0 m=nil [select, 2 minutes, locked to thread]:
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.gopark(0xc00049cfa8?, 0x2?, 0x0?, 0xa6?, 0xc00049cf94?)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/proc.go:435 +0xce fp=0xc00049ce20 sp=0xc00049ce00 pc=0x47ddae
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.selectgo(0xc00049cfa8, 0xc00049cf90, 0x0?, 0x0, 0x40a2b28?, 0x1)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/select.go:351 +0x837 fp=0xc00049cf58 sp=0xc00049ce20 pc=0x45add7
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.ensureSigM.func1()
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/signal_unix.go:1085 +0x192 fp=0xc00049cfe0 sp=0xc00049cf58 pc=0x4780f2
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.goexit({})
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/asm_amd64.s:1700 +0x1 fp=0xc00049cfe8 sp=0xc00049cfe0 pc=0x485f01
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: created by runtime.ensureSigM in goroutine 53
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/signal_unix.go:1068 +0xc8
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: goroutine 66 gp=0xc000582700 m=7 mp=0xc000100808 [syscall]:
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.notetsleepg(0x649c980, 0xffffffffffffffff)
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/lock_futex.go:123 +0x29 fp=0xc0017867a0 sp=0xc001786778 pc=0x41ad69
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: os/signal.signal_recv()
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/sigqueue.go:152 +0x29 fp=0xc0017867c0 sp=0xc0017867a0 pc=0x480029
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: os/signal.loop()
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         os/signal/signal_unix.go:23 +0x13 fp=0xc0017867e0 sp=0xc0017867c0 pc=0xe463f3
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: runtime.goexit({})
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         runtime/asm_amd64.s:1700 +0x1 fp=0xc0017867e8 sp=0xc0017867e0 pc=0x485f01
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: created by os/signal.Notify.func1.1 in goroutine 53
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]:         os/signal/signal.go:152 +0x1f
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: rax    0xfffffffffffffffc
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: rbx    0x0
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: rcx    0x487d23
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: rdx    0x0
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: rdi    0x6471dc0
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: rsi    0x80
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: rbp    0x7ff1a60ded40
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: rsp    0x7ff1a60decf8
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: r8     0x0
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: r9     0x0
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: r10    0x7ff1a60ded30
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: r11    0x246
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: r12    0x7ff1a60ded30
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: r13    0xffffffffffffff80
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: r14    0xc000002c40
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: r15    0x7ffffa95ae80
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: rip    0x487d23
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: rflags 0x246
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: cs     0x33
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: fs     0x0
Sep 08 00:48:11 hydrogen gitea-pre-start[627375]: gs     0x0
Sep 08 00:49:41 hydrogen systemd[1]: gitea.service: State 'final-watchdog' timed out. Killing.
Sep 08 00:49:41 hydrogen systemd[1]: gitea.service: Killing process 627375 (.gitea-wrapped) with signal SIGKILL.
```
