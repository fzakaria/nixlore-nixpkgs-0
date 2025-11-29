From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kanidm: add support for kanidm unixd config v2
Date: Sat, 29 Nov 2025 15:33:10 +0000
Message-ID: <432765.c3591755056@nixpkgs.nixlore.dev>
In-Reply-To: <432765@nixpkgs.nixlore.dev>
References: <432765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432765#issuecomment-3591755056
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned at https://github.com/NixOS/nixpkgs/issues/391080#issuecomment-3369800114, in order for some of the new settings to be effective, there need to be some more changes to this module so that the kanidm module is loaded before the files module in the group nss database (sorry if the terminology is wrong). Maybe this is also the case for other entries; my uneducated guess would be something like this:

```nix
system.nssDatabases.group = lib.mkOrder 490 (optional cfg.enablePam "kanidm");
```
