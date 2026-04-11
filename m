From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/esphome: replace DynamicUser with static system user
Date: Sat, 11 Apr 2026 02:55:47 +0000
Message-ID: <508178.c4227995578@nixpkgs.nixlore.dev>
In-Reply-To: <508178@nixpkgs.nixlore.dev>
References: <508178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508178#issuecomment-4227995578
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > One thing I'm not sure how to handle: users with existing data in /var/lib/private/esphome will need to move it to /var/lib/esphome and chown to esphome:esphome.
> 
> Since it's a breaking change, this at least needs a mention in the release notes.

It isn't really a breaking change. I disabled DynamicUser and systemd does everything for you:

```
Apr 11 04:50:21 esphome systemd[1]: Started ESPHome dashboard.
Apr 11 04:50:21 esphome (esphome)[1916]: esphome.service: Found pre-existing private StateDirectory= directory /var/lib/private/esphome, migrating to /var/lib/esphome.
Apr 11 04:50:21 esphome (esphome)[1916]: esphome.service: Apparently, service previously had DynamicUser= turned on, and has now turned it off.
```

> It's a shame to lose DynamicUser

No, it really isn't. We are easily storing a few 100 MBs of cached data in many files, the existing socket option works poor with DynamicUser and it causes permission errors and all of that for very little benefit.

> especially since the upstream fix might be easy if only the developers know. Is it worth raising an issue at [esphome/esphome](https://github.com/esphome/esphome) ?

I do not think fixing that is easy. It might need fixes in esphome and platformio and maybe also some third component and they will likely tell you to use their esphome docker image or the home assistant addon.
