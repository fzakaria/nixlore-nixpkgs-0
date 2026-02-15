From: "Trivaris" <Trivaris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Sun, 15 Feb 2026 11:01:32 +0000
Message-ID: <487045.c3904220178@nixpkgs.nixlore.dev>
In-Reply-To: <487045@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#issuecomment-3904220178
X-GitHub-Login: Trivaris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That Error used to happen, but with the latest two commits, the diffs should build the libraries with the millennium path baked in.

```log
[58:02.037] BOOTSTRAP-INFO Setting up proxy hooks...
[58:02.037] BOOTSTRAP-INFO Bootstrap library loaded successfully. Using Millennium library at: /nix/store/rnv9p2d1pqd58x0sn302x9hnijknn562-millennium-2.34.0/lib/libmillennium_x86.so
[58:02.391] INFO [Millennium] Setting up environment for Steam process: /home/trivaris/.local/share/Steam/ubuntu12_32/steam
```

After running


```
nixpkgs-millennium on  add-millennium-package took 4m31s 
❯ nix run .#nixpkgs-review -- pr 487045

...

.cache/nixpkgs-review/pr-487045-1 via  impure (review-shell) 
❯ results/steam-millennium-x86_64-linux/bin/steam 

```
