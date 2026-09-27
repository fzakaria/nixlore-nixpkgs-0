From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/beszel.agent: fix GPU monitoring, expose SKIP_GPU and GPU_COLLECTOR
Date: Sun, 27 Sep 2026 15:21:00 +0000
Message-ID: <508090.c5857138317@nixpkgs.nixlore.dev>
In-Reply-To: <508090@nixpkgs.nixlore.dev>
References: <508090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508090#issuecomment-5857138317
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@akotro heads-up: this PR touches your zfs change from #566007. It keeps `PrivateUsers=false` for zfs (the zfs 2.2 user-namespace issue from #264071) but replaces `PrivateDevices=false` with `DeviceAllow=/dev/zfs rw`, the same as `syncoid`, so zfs hosts keep a private `/dev`. I'll verify it on a zfs machine of mine; if you want to double-check on your setup as well, that would be welcome.

@SuperSandro2000 @BonusPlay rebased and the collector logic moved into a single top-level table as requested — could you take another look?
