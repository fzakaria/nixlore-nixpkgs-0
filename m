From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vermouth: init at 1.9.7
Date: Sun, 26 Jul 2026 18:43:20 +0000
Message-ID: <545601.r4782337202@nixpkgs.nixlore.dev>
In-Reply-To: <545601@nixpkgs.nixlore.dev>
References: <545601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545601#pullrequestreview-4782337202
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for packaging this. Been meaning to try Vermouth out.

Biggest problem I see is with the desktop entry creation. It uses the path to the wrapped executable. Could be a quirk of `nixpkgs-review`, I suppose, but would be nice if it was `/run/current-system/sw/bin/vermouth`, etc.

```
[Desktop Entry]
Type=Application
Name=Blake Stone: Aliens of Gold
Exec='/nix/store/46v3r9jq0wjbfhmv6cj6y6axang8n0dx-vermouth-1.9.7/bin/.vermouth-wrapped' --launch-id "2979f70a-5e2b-4648-9584-5ab8fd417885"
Terminal=false
Categories=Game;
Icon=com.dekomote.vermouth
Comment=Launched via Vermouth
X-Vermouth-AppId=2979f70a-5e2b-4648-9584-5ab8fd417885

```

Minor nits, and small error in my testing: `qt.qpa.services: Failed to register with host portal QDBusError("org.freedesktop.portal.Error.Failed", "Could not register app ID: App info not found for 'com.dekomote.vermouth'")` Don't think it's affecting the app in any way, but wanted to note it.

Can we also add a `versionCheckHook`/doInstallCheck?
