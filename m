From: "ahoneybun" <ahoneybun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cosmic: disable libcosmicAppHook includeSettings by default
Date: Tue, 28 Oct 2025 13:07:48 +0000
Message-ID: <456211.c3456387601@nixpkgs.nixlore.dev>
In-Reply-To: <456211@nixpkgs.nixlore.dev>
References: <456211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456211#issuecomment-3456387601
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Do we still need cosmic-settings in other COSMIC apps then?
> 
> I strongly suspect it's still needed for some COSMIC apps.
> 
> At first, I tried to simply disable `includeSettings` by default in [libcosmicAppHook](https://github.com/NixOS/nixpkgs/blob/34993c0910e0d4c6d396bd382e822eb26f7e0921/pkgs/by-name/li/libcosmicAppHook/package.nix#L19), but it caused some side effects - some desktop apps, for example, were failing to correctly determine the system light/dark theme setting, and were defaulting to light mode. Here's a log snippet from that:
> 
> ```
> cosmic-session[57928]:  ERROR cosmic::theme::portal                                     > Failed to get the color scheme Portal(ZBus(MethodError(OwnedErrorName("org.freedesktop.DBus.Error.TimedOut"), Some("Failed to activate service 'org.freedesktop.portal.Desktop': timed out (service_start_timeout=120000ms)"), Msg { type: Error, serial: 9, sender: UniqueName("org.freedesktop.DBus"), reply-serial: 86, body: Str, fds: [] })))
> ```
> 
> It would be good to get some confirmation from someone who has a deep understanding of the dependency relationships between COSMIC Settings app and other COSMIC apps.

Perhaps ask in the Pop!_OS Mattermost where the COSMIC developers are?
