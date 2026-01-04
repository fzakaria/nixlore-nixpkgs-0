From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] switch-to-configuration-ng: fix systemd reexec/reload
Date: Sun, 04 Jan 2026 04:20:35 +0000
Message-ID: <476759.rc2659313967@nixpkgs.nixlore.dev>
In-Reply-To: <476759.patch.039a1bee5f01@nixpkgs.nixlore.dev>
References: <476759@nixpkgs.nixlore.dev> <476759.patch.039a1bee5f01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476759#discussion_r2659313967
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

Shouldn't this be the other way around? I think it causes a race condition: if reexec/reload finishes before we change `systemd_is_reloading` then we'll hang forever.
