From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gnome-keyring: 50.0 -> 51.1, enable systemd socket activation
Date: Wed, 11 Nov 2026 13:16:42 +0000
Message-ID: <586703.c6796848786@nixpkgs.nixlore.dev>
In-Reply-To: <586703@nixpkgs.nixlore.dev>
References: <586703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586703#issuecomment-6796848786
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fun fact i found while working on this, the gnome keyring doesnt always lock on user logout. GNOME resolves this by accident. At logout, gnome-session stops the user's D-Bus bus,

> We trigger a restart of DBus after reaching the shutdown target this is a workaround so that DBus services that do not connect to the display server are shut down after log-out.

[gnome-session-shutdown.target#L26-33](https://gitlab.gnome.org/GNOME/gnome-session/-/blob/90f0162787bfff15fc077bec84d2f9c2b7add362/data/gnome-session-shutdown.target#L26-33)

Not locking on user logout seems like the expected behaviour, I can't find any examples of a distro addressing this. 

Source (gnome-keyring 51.1, systemd 262):
- Control protocol has INITIALIZE/UNLOCK/CHANGE/QUIT, no LOCK. `pam_sm_close_session` is a no-op.
- INITIALIZE drops `XDG_SESSION_ID` (`GKD_UTIL_IN_ENVIRONMENT`); the watcher starts only in `main()`.
- `org.freedesktop.Secret.Service.LockService` destroys every transient credential, which
  includes the PAM login credential (`gkd-login.c` sets `CKA_GNOME_TRANSIENT`). No prompt.
- Daemon quits on session-bus close (`gkd-dbus.c:56`), exit 0, so `Restart=on-failure` skips it.
- logind writes `/run/systemd/users/$UID` on session stop; user `State` becomes `closing`
  or `lingering` once no session is online; `State` emits no D-Bus signals.

related:
- Debian apply a [patch](https://salsa.debian.org/gnome-team/gnome-keyring/-/blob/a8bbfe9f7fddc79093a3baa6f40cd6591a159152/debian/patches/systemd-Start-with-graphical-session-instead-of-default.patch) that makes the keyring only unlock on desktop start but they don't add locking it when user logs out. 
- Related issue from oo7: https://github.com/linux-credentials/oo7/issues/548
