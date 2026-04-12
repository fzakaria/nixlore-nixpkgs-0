From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Sun, 12 Apr 2026 11:12:37 +0000
Message-ID: <494583.c4231374822@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-4231374822
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a downgrade is not possible

I found some more details:

The Ceph `mon` also doesn't like a downgrade; when downloaded from 20.2.1 to 19.2.2, it fails at startup with this error:

```
ceph-mon[1833226]: 2026-04-12T11:11:11.910+0000 7fceef12a6c0 -1 ERROR: on disk data includes unsupported features: compat={},rocompat={},incompat={17=tentacle ondisk layout}
```
