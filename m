From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: start vconsole-setup service after local-fs.target
Date: Thu, 07 Aug 2025 06:29:55 +0000
Message-ID: <430883.c3162682558@nixpkgs.nixlore.dev>
In-Reply-To: <430883@nixpkgs.nixlore.dev>
References: <430883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430883#issuecomment-3162682558
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What doesn't make any sense, to me, is that it says a Nix store path doesn't exists: that can only mean that either /nix/store as a whole doesn't exist or the store is corrupted.
Excluding the latter, I think that is only possible if you're still in stage-1, with only the ramdisk fs available, because otherwise the systemd binary and all of its configuration wouldn't be available as well.

If you are really not using the systemd initrd, and the error does not come from stage-1, and the store is not corrupted, well then there must be something really cursed with your filesystem or I'm out of ideas.
