From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linphone: UI scaling issue
Date: Mon, 09 Mar 2026 10:57:24 +0000
Message-ID: <487639.c4022901609@nixpkgs.nixlore.dev>
In-Reply-To: <487639@nixpkgs.nixlore.dev>
References: <487639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487639#issuecomment-4022901609
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mine runs under native wayland:

```
2026-03-09 11:51:47:731 [app] MESSAGE [App]: Display server : wayland
```

It's weird that for the app image version, scale factor `1` makes it look correct, but for the native one you need `2`. If I set the scale factor to `2`, it opens essentially fullscreen for me.

Are there any suspicious variables in your environment? E.g. try `printenv | grep QT_` and see what pops up.

If not, could you try booting into a regular desktop session, e.g. KDE? Via something like:

```nix
services.displayManager.sddm.enable = true;
services.desktopManager.plasma6.enable = true;
```

And then logging in to the Plasma Wayland session. I do think it is some sort of env / config issue.
