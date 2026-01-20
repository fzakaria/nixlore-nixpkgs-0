From: "egorkonovalov" <egorkonovalov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] anki: fix importing file crash
Date: Tue, 20 Jan 2026 08:11:22 +0000
Message-ID: <481574.c3771575791@nixpkgs.nixlore.dev>
In-Reply-To: <481574@nixpkgs.nixlore.dev>
References: <481574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481574#issuecomment-3771575791
X-GitHub-Login: egorkonovalov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't looked into this a lot, but I do know that the `wrapGAppsHook` is only needed when a gtk file picker is used. That's a system thing not an Anki (which is a Qt app) thing, so it may not make sense to have the hook in everyone's Anki.

Understand the concern about purity, but this is a runtime requirement for functionality, not just a cosmetic one.

When Anki runs on a GTK-based desktop (like GNOME, which is the default for many NixOS users), Qt loads `libqgtk3` to draw the native file picker. This integration crashes the application if the `org.gtk.Settings.FileChooser` schema provided by GTK3 is missing from `XDG_DATA_DIRS`.

Since NixOS does not provide global schemas, the package must explicitly provide them to the wrapper.
