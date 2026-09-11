From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/lk-jwt-service:_update_configuration_opti?= =?utf-8?q?ons_to_align_with_upst=E2=80=A6?=
Date: Fri, 11 Sep 2026 16:23:12 +0000
Message-ID: <548367.c5637435629@nixpkgs.nixlore.dev>
In-Reply-To: <548367@nixpkgs.nixlore.dev>
References: <548367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548367#issuecomment-5637435629
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Marking this PR as a draft for now, as I'm sure there will be more suggested changes.
> 
> My main goal is to get a _working_ Element Call on [Tuwunel](https://matrix-construct.github.io/tuwunel/calls/matrix_rtc.html).

There hasn't been any further objections so I imagine it can be undrafted (also tbh if you could update this to 0.7.0 which released yesterday at the same time that would be fantastic)

Also might be a bit out of scope but for the livekit module itself (not lk-jwt-service), doesn't have
```
systemd.services.livekit = {
  requires = [
    "redis-livekit.service"
  ];
  after = [
    "redis-livekit.service"
  ];
};
```
so might be useful to add that to prevent a startup race too :p
