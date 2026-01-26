From: "aorith" <aorith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: silverbullet: plugs not packaged with the server
Date: Mon, 26 Jan 2026 18:30:01 +0000
Message-ID: <483982.c3801082967@nixpkgs.nixlore.dev>
In-Reply-To: <483982@nixpkgs.nixlore.dev>
References: <483982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483982#issuecomment-3801082967
X-GitHub-Login: aorith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

Could you please provide the steps to reproduce it on a clean instance?

For example I just installed it on a clean x86 linux system with:

```nix
services.silverbullet.enable = true;
```

Without further configuration, the data directory for silverbullet lives on `/var/lib/silverbullet` and the owner is `silverbullet`:

```sh
$ sudo ls -l /var/lib/silverbullet/
total 12
-rw-r--r-- 1 silverbullet silverbullet  284 ene  9 21:03  CONFIG.md
-rw-r--r-- 1 silverbullet silverbullet 2986 ene  9 21:03  index.md
```

After that I went to `Library Manager` and installed two "std" plugins:

- Tree View
- Silversearch

When the download & install was done I was able to search using silversearch or open the tree view.

On disk the following files/dirs where created:

```
$ sudo ls -l /var/lib/silverbullet/Library/mrmugame/
total 112
-rw-r--r-- 1 silverbullet silverbullet   7285 ene 26 19:22 Silversearch.md
-rw-r--r-- 1 silverbullet silverbullet 104145 ene 26 19:22 silversearch.plug.js

$ sudo ls -l /var/lib/silverbullet/Library/joekrill/
total 104
-rw-r--r-- 1 silverbullet silverbullet  3072 ene 26 19:22 silverbullet-treeview.md
-rw-r--r-- 1 silverbullet silverbullet 98388 ene 26 19:22 treeview.plug.js
```
