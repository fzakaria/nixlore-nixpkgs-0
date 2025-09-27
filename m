From: "4JX" <4JX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ckb-next 0.6.2 [missing dbusmenu-qt5, breaking change in last 24h]
Date: Sat, 27 Sep 2025 15:52:06 +0000
Message-ID: <444209.c3341875413@nixpkgs.nixlore.dev>
In-Reply-To: <444209@nixpkgs.nixlore.dev>
References: <444209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444209#issuecomment-3341875413
X-GitHub-Login: 4JX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is caused by https://github.com/NixOS/nixpkgs/pull/443745. `dbusmenu-qt5` is [only used on the Qt5 variant of the app](https://github.com/ckb-next/ckb-next/blob/4bf942dba5e73c2778ef797b6b8dd6b0239aca9a/src/gui/CMakeLists.txt#L336-L346) (as per the name implies).

I believe it does not outright give an error on the nix eval side because the package name now references the top-level lib by that same name, which appears to be another thing entirely.

https://github.com/user-attachments/assets/ff12e716-9896-4279-a3fc-91275a7cde2e

There's two ways that I see to go about this:
- Temporarily apply the `USE_DBUS_MENU` flag bandaid, or restore `libsForQt5.libdbusmenu`
- Update the app to run on Qt6, which uses a vendored version of that dependency. (PR drafted for that path)

@emilazy Since you were the one to drop the Qt5 package, I'm mentioning you here to see what the better option is/what the reasoning for the drop was.
