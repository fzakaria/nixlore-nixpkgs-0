From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] switch-to-configuration-ng: fix systemd reexec/reload
Date: Mon, 05 Jan 2026 17:00:04 +0000
Message-ID: <476759.rc2662187160@nixpkgs.nixlore.dev>
In-Reply-To: <476759.rc2659313967@nixpkgs.nixlore.dev>
References: <476759@nixpkgs.nixlore.dev> <476759.rc2659313967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476759#discussion_r2662187160
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
> @@ -1691,9 +1691,11 @@ won't take effect until you reboot the system.
>      if restart_systemd {
>          eprintln!("restarting systemd...");
>          _ = systemd.reexecute(); // we don't get a dbus reply here
> +        *systemd_is_reloading.borrow_mut() = true;

I meant that the lines should be swapped, i.e.:
```rs
        *systemd_is_reloading.borrow_mut() = true;
        _ = systemd.reexecute(); // we don't get a dbus reply here
```

Otherwise, in the following (extremely unlikely) case, we would wait forever:
1. `systemd.reexecute`/`reload` is called
1. systemd starts reloading and sends reloading signal with value `true`
1. systemd finished reloading and sends reloading signal with value `false`
1. `switch-to-configuration-ng` has been stalled until now and only now `*systemd_is_reloading.borrow_mut() = true;` executes
1. infinite loop waiting for systemd to send reloading signal with value `false`, which never happens because it has sent that already
