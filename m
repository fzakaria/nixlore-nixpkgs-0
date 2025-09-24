From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: Change service type to `notify` like upstream
Date: Wed, 24 Sep 2025 08:29:48 +0000
Message-ID: <445625.c3327196495@nixpkgs.nixlore.dev>
In-Reply-To: <445625@nixpkgs.nixlore.dev>
References: <445625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445625#issuecomment-3327196495
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.
I've been looking at the service definition after the 2 latest GH issues raised and there are a few other problems.
E.g. `DynamicUser = true;` should probably be removed or we need to do some kind of overhaul

Providing `StateDirectory` allows systemd to treat the service as actually dynamic.

```
Sep 23 09:20:07 nixos (ec-setup)[869]: crowdsec.service: Found pre-existing public StateDirectory= directory /var/lib/crowdsec, migrating to /var/lib/private/crowdsec.
Sep 23 09:20:07 nixos (ec-setup)[869]: crowdsec.service: Apparently, service previously had DynamicUser= turned off, and has now turned it on.
```

And other stuff related to the GH issues. I'm still fairly early in my tinkering.

---

Since this PR makes sense on it's own I don't want to block merging, but I do want to get some discussion started.
