From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapserver: add dbus config for avahi
Date: Sun, 02 Aug 2026 09:57:50 +0000
Message-ID: <548066.r4838029365@nixpkgs.nixlore.dev>
In-Reply-To: <548066@nixpkgs.nixlore.dev>
References: <548066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548066#pullrequestreview-4838029365
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Adding a static user has it's downsides. I remember `DynamicUser` automatically enables some other restrictions on the service that we'd remove with this change. 
Can you compare the output of
```
systemd-analyze security snapserver
```
before and after this patch?

I feel like a cleaner fix would be to create a dedicated dbus policy with bound to an `avahi-snapserver` group and attach that to the snapserver service via `SupplementaryGroups`.
