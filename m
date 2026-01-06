From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/actual: Fix access denied errors by exposing user, group and dataDir options
Date: Tue, 06 Jan 2026 19:33:13 +0000
Message-ID: <470256.c3716029874@nixpkgs.nixlore.dev>
In-Reply-To: <470256@nixpkgs.nixlore.dev>
References: <470256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470256#issuecomment-3716029874
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Done
> 
> The tests don't run successfully yet. Maybe you need to create the `/var/lib/actual-test` folder using `systemd.tmpfiles`?
> 
> ```
> machine2 # [    7.406986] systemd-logind[641]: Watching system buttons on /dev/input/event2 (Power Button)
> machine2 # [    7.458514] (re-start)[801]: actual.service: Failed to set up mount namespacing: /var/lib/actual-test: No such file or directory
> machine2 # [    7.462062] (re-start)[801]: actual.service: Failed at step NAMESPACE spawning /nix/store/vjvz5x40vqkqw3mi75lnri7nzb32bgza-unit-script-actual-pre-start/bin/actual-pre-start: No such file or directory
> machine2 # [    7.469287] systemd[1]: actual.service: Control process exited, code=exited, status=226/NAMESPACE
> machine2 # [    7.473264] systemd[1]: actual.service: Failed with result 'exit-code'.
> machine2 # [    7.475953] systemd[1]: Failed to start Actual server, a local-first personal finance app.
> ```

Oops, that's right
