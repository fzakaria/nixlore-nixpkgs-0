From: "VlaDexa" <VlaDexa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Dedup bcachefs filesystems before unlocking
Date: Mon, 18 Aug 2025 07:40:04 +0000
Message-ID: <429126.c3195502987@nixpkgs.nixlore.dev>
In-Reply-To: <429126@nixpkgs.nixlore.dev>
References: <429126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429126#issuecomment-3195502987
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For one thing, the thing we actually want to dedup on is the FS UUID, not the devices and not the mountpoints. 

A user can specify their fs by `/dev/disk/by-uuid/*` and this will work just fine. It will also work for all the users of `disko`, because it does exactly that.

> Technically, robustly speaking, this information is only available at runtime.

Well, we do have access to runtime scripting, but I assume this doesn't need this much complexity nor do I want to implement fetching bcachefs's UUID's and deduping all in bash.

> For systemd stage 1 and stage 2, we should simply change the systemd-ask-password call to use --keyname=cryptsetup and --accept-cached

This allows for only one password, which won't be compatible with a user having multiple bcachefs filesystems with different passphrases.
