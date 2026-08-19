From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client: unable to login to server
Date: Wed, 19 Aug 2026 20:17:41 +0000
Message-ID: <551583.c5347512749@nixpkgs.nixlore.dev>
In-Reply-To: <551583@nixpkgs.nixlore.dev>
References: <551583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551583#issuecomment-5347512749
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `QML_DISABLE_DISK_CACHE=1 nextcloud` fixes the problem with the latest version.

---

I was testing the flake in the [upstream repo](https://github.com/nextcloud/desktop/blob/master/admin/nix/flake.nix) and made some changes to get it working. There was one thing with the wrapper `--set QML_DISABLE_DISK_CACHE "1"` that got it to work on this package. Otherwise it fails to start but is still visible in the tray. Seems odd since I think that option is supposed to be on by default looking at a previous PR. Still investigating.

I also noticed that the package uses `kde-open` which is why it balks on the upstream nix since they use `--set` instead of `--prefix` or `--suffix` for the PATH.
