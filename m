From: "cyrneko" <cyrneko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_xdg-desktop-portal:_x-d-p_does_not_acquire_OpenURI_?= =?utf-8?q?=E2=86=90=E2=86=92_AppChooser_unless_restarted?=
Date: Tue, 16 Jun 2026 21:39:32 +0000
Message-ID: <532476.c4723870897@nixpkgs.nixlore.dev>
In-Reply-To: <532476@nixpkgs.nixlore.dev>
References: <532476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532476#issuecomment-4723870897
X-GitHub-Login: cyrneko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

edit: I have investigated some more, and have found that `xdg-desktop-portal{,-gtk,-pantheon}` take a *really* long time to start until they eventually give up due to a timeout and are restarted at which point they land in a state in which some or all portals do not properly work. Additionally, the pantheon desktop itself will only start once all three of these portal services are up, which means this also causes longer startup times.

My guess is that it's something about the order services are started in? I will have to compare the nixOS systemd services with what upstream elementaryOS has to be sure.

edit 2: it does not seem to be the order, the systemd services in an official elementaryOS ISO are practically identical, minus a dependency (`Requires`,`After`) for `dbus.service`. What **IS** different however is that `xdg-desktop-portal-pantheon` takes really long to start because it cannot query for `org.freedesktop.portal.Settings version` (or similar. I accidentally cleared the logs already...)

edit 3: okay, player around a bit with `dbus-monitor --session`, it seems that everything is waiting for `org.freedesktop.impl.portal.Settings` because at the precise second that interface becomes available and is queried, the UI appears. 

edit 4: to be clear, **this seems to also affect other desktops**, the same "restart x-d-p" workaround also works on KDE Plasma 6 (6.6.x) for when the `OpenURI` portal isn't working. The screencast portal also commonly fails.
