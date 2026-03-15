From: "midnightveil" <midnightveil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/homepage-dashboard: disk resources give 'Drive not found for target: /dev/nvme0n1p4' and information does not show
Date: Sun, 15 Mar 2026 09:37:25 +0000
Message-ID: <500003.c4062660550@nixpkgs.nixlore.dev>
In-Reply-To: <500003@nixpkgs.nixlore.dev>
References: <500003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500003#issuecomment-4062660550
X-GitHub-Login: midnightveil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It appears that your widgets configuration is wrong. You need to specify the mount path, rather than the device path. homepage-dashboard uses fsSize.mount to filter (see [here](https://github.com/gethomepage/homepage/blob/34be817eb22b62bf26742fc305b46d264180e7d2/src/pages/api/widgets/resources.js#L41)). And the result of fsSize looks like the following:

That makes no difference. I'm also using a mountpoint for a different drive and it's still not readable. Also, I've had this setup for a year or so, and it was working at one point — I just never got around to debugging why it broke until now.

e.g.:
```
[2026-03-15T09:37:56.063Z] warn: <resources> Drive not found for target: /media
```
