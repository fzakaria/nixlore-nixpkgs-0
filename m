From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anytype: fix desktop entry wrapper
Date: Fri, 01 May 2026 13:17:10 +0000
Message-ID: <514596.c4359447479@nixpkgs.nixlore.dev>
In-Reply-To: <514596@nixpkgs.nixlore.dev>
References: <514596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514596#issuecomment-4359447479
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmmm, so I've been starting various versions of Anytype for the past hour trying to understand what's happening.

1. We ship a .desktop file with `Exec=anytype %U` which is installed to `/etc/profiles/per-user/$USER/share/applications.anytype.desktop` (or the system-wide equivalent I guess, I'm using it user-wide through HM)
2. Anytype, when started, creates a new desktop file in `~/.local/share/applications`, unless the file already exists (can be just an empty file)
3. Without the PR, the file contains `Exec="/nix/store/mis5x6dvbbvyr3fqwfl7f9wqiq3wy2zd-electron-unwrapped-41.2.0/libexec/electron/electron" %u`
4. WIth the PR, the file contains `Exec="/nix/store/r5g7j42khv5dw84awf2jxhac76px5qp9-anytype-0.54.11/bin/anytype" %u`

While 4. at first seems an improvement over 3., I don't think either is desirable over using what we ship in 1., given 2. On my desktop, the local non-nix .desktop was months old, so starting Anytype using the desktop entry didn't work at all, as it was referencing an older Electron which has long been GC'd. In other words, the local, app-created .desktop file will periodically lead to the desktop entry not working at all, 3. on electron updates, 4. on anytype updates, which is arguably more common and worse :/

I think the right thing here would be to patch this behavior out, so there's no impure .desktop entry messing things up.

@Adda0 @kira-bruneau What do you think?
