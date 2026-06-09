From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: fix missing systemd-udev-settle dependency
Date: Tue, 09 Jun 2026 17:24:38 +0000
Message-ID: <529602.c4662262411@nixpkgs.nixlore.dev>
In-Reply-To: <529602@nixpkgs.nixlore.dev>
References: <529602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529602#issuecomment-4662262411
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It makes me wonder if you've got mountpoint=/var/lib/forgejo on a dataset while also having that dataset listed in fileSystems, which is an invalid configuration.

That so new to me. Actually I thought the opposite is true as otherwise the datasets are mounted without any mount units being generated which misses important dependency chains.
The source of that is also not mine or his or our configs but https://github.com/nix-community/disko/blob/24fed06cac83bcc44ac8efbb57cab1a82fa0bedc/lib/types/zfs_fs.nix#L176

Or do we have a systemd generator in the meantime which takes care of that and now maybe duplicated mount units exist? 

If so we should get the disko people into the loop to update their golden configuration for that.
