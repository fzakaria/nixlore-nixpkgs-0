From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: recommend formatting ext4 disks with a lower bytes-per-inode ratio
Date: Thu, 24 Sep 2026 08:23:04 +0000
Message-ID: <566013.c5810565068@nixpkgs.nixlore.dev>
In-Reply-To: <566013@nixpkgs.nixlore.dev>
References: <566013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566013#issuecomment-5810565068
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your review @riotbib :)

Yes, it's somewhat opinionated, but so is choosing ext4 (or the 512 MB for the `/boot` partition).
That section is in my opinion about giving newcomers a good start with somewhat sane defaults. And the default `bytes-per-inode` ratio just isn't working out for a system with a Nix store.

I've had it happen that i just wasn't able to clear enough files to get garbage collection going. And the problem wasn't space (there was enough of that) but inodes. That's a rather hard to identify and then possibly even harder to solve problem. In the end i ended up reinstalling the system. That's a seriously bad experience which can impact your overall experience with NixOS dramatically.

Experienced users aren't going to follow that section to the letter so there isn't much harm happening there. And for less experienced users the cost of that recommendation is scaling linearly to the disk size. That seems acceptable in my eyes. Especially since this is something that you simply can't change later without reformatting.

Documenting possible fixes for out of inodes problems still is a good idea but for newcomers, who would like to just get started quickly, i think giving them a sane default (with the Nix store in mind) is a better way of helping them.
