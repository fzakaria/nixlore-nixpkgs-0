From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/homepage-dashboard: disk resources give 'Drive not found for target: /dev/nvme0n1p4' and information does not show
Date: Thu, 16 Apr 2026 17:23:17 +0000
Message-ID: <500003.c4262080521@nixpkgs.nixlore.dev>
In-Reply-To: <500003@nixpkgs.nixlore.dev>
References: <500003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500003#issuecomment-4262080521
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `nsenter is working for me` if you entered a root shell there, unless you had commands in between that you omitted.

If `nsenter` did actually work, can you see what the `systeminformation` npm package that homepage-dashboard is using can see?

```
$ nix-shell -p nodejs
[nix-shell:/tmp/fs-test] $ npm install systeminformation

added 1 package in 685ms

1 package is looking for funding
  run `npm fund` for details
[nix-shell:/tmp/fs-test]$ node
Welcome to Node.js v22.22.0.
Type ".help" for more information.
> const si = require("systeminformation");
undefined
> si.fsSize().then((data) => console.log(data))
> [
  {
    fs: '/dev/dm-0',
    ...
  }
]
