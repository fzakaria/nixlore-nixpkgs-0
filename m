From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qbittorrent: fix legacy default mode on declarative installs
Date: Sun, 10 May 2026 23:48:15 +0000
Message-ID: <518616.c4416659516@nixpkgs.nixlore.dev>
In-Reply-To: <518616@nixpkgs.nixlore.dev>
References: <518616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518616#issuecomment-4416659516
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> looks all good, worked as expected on my machine, some other good updates (password catch, `.isDefined`), addresses discussed approach.

Thanks! I appreciate the review.

> or am I confusing Qt as in qt.io with Qt as in a short form of q(bit-)T(orrent) lol..

Haha no I meant Qt as in qt.io too. I was doing some digging on it because it seemed atypical. The settings format comes from Qt's [QSettings class](https://doc.qt.io/qt-6/qsettings.html) with the `IniFormat`, which qBittorrent uses [here](https://github.com/qbittorrent/qBittorrent/blob/3d376efa4624/src/base/profile_p.cpp#L171-L180).

> if you could elaborate here that'd be appreciated as it'd become good reason to include the type as typical, (get the generator included etc).

There are a few other formats like `NativeFormat` and some Windows/WASM specific options, but the qBittorrent source comments specifically mention using `IniFormat` for cross-platform portability. That's what translates between `setValue("BitTorrent/Session/Port", 1234)` code-side and `[BitTorrent]` + `Session\Port=1234` on-disk.

Probably out of scope for this PR, but I'd be happy to submit something like a `pkgs.formats.qSettingsIni` if it seems like there's interest/utility. Glancing at the docs it seems like there would be more to it than the `gendeepINI` helper in this module (like special characters handling that qBittorrent doesn't need), but it's probably nothing exotic.
