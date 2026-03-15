From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/homepage-dashboard: disk resources give 'Drive not found for target: /dev/nvme0n1p4' and information does not show
Date: Sun, 15 Mar 2026 08:35:02 +0000
Message-ID: <500003.c4062566183@nixpkgs.nixlore.dev>
In-Reply-To: <500003@nixpkgs.nixlore.dev>
References: <500003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500003#issuecomment-4062566183
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that your widgets configuration is wrong. You need to specify the mount path, rather than the device path. homepage-dashboard uses fsSize.mount to filter (see [here](https://github.com/gethomepage/homepage/blob/34be817eb22b62bf26742fc305b46d264180e7d2/src/pages/api/widgets/resources.js#L41)). And the result of fsSize looks like the following:

```js
{
    fs: '/dev/nvme0n1p1',
    type: 'vfat',
    size: 535805952,
    used: 272285696,
    available: 263520256,
    use: 50.82,
    mount: '/boot',
    rw: true
  }
```
