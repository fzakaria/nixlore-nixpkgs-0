From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: add systemd unit tests
Date: Fri, 24 Apr 2026 17:02:19 +0000
Message-ID: <512912.c4314921330@nixpkgs.nixlore.dev>
In-Reply-To: <512912@nixpkgs.nixlore.dev>
References: <512912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512912#issuecomment-4314921330
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed up some new changes basing off ceph-single-node-bluestore-dmcrypt instead. Having to do some tricks to avoid OOM. We can _almost_ make use of the upstream `ceph-volume@` unit but alot of the activation builtin systemd behavior doesn't play nicely with read only etc. But for the most part, the other units like `ceph-osd@` just work. They just need to be explicitly installed as `systemd.packages` doesn't automatically process the `[Install]` section.
