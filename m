From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_26.05_=E2=80=93_Release_schedule?=
Date: Wed, 06 May 2026 14:19:14 +0000
Message-ID: <503391.c4389005044@nixpkgs.nixlore.dev>
In-Reply-To: <503391@nixpkgs.nixlore.dev>
References: <503391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503391#issuecomment-4389005044
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that Chromium and derivative browsers have been accidentally storing passwords in plain-text on disk even when `services.gnome.gnome-keyring.enable = true;` is enabled, due to lacking `libsecret` on `LD_LIBRARY_PATH`.

* https://github.com/NixOS/nixpkgs/issues/420969#issuecomment-4388861322

The fix to that will likely need a release notes entry because Chromium does not migrate passwords when switching their storage backend, so:

* Users' stored passwords will just disappear unless backed up explicitly when running the old password store. 
* The old plain-text passwords are still on disk until deleted explicitly.

Should this be fixed for 26.05, or next release?

(CC maintainers @networkException @emilylange)
