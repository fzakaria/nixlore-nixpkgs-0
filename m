From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: Remove `default = "auto"` from `fsType`
Date: Sun, 21 Sep 2025 05:27:15 +0000
Message-ID: <444829.c3315513909@nixpkgs.nixlore.dev>
In-Reply-To: <444829@nixpkgs.nixlore.dev>
References: <444829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444829#issuecomment-3315513909
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem is that anyone with fsType = "auto"; for an ext file system in initrd will fail to boot

Do you think we should make that clear in the release notes? Right now the PR only updates the release notes to say that the usage of `fsType = "auto"` is 'discouraged', but I think it should instead say "should not be used because it can cause a failure to boot", just to make it more concerning.

This is especially true since systemd initrd is aiming to be the default way to boot NixOS. We'd probably want to actively prevent things that could break that.
