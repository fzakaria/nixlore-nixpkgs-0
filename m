From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/image/repart: flaky reproducibility with erofs and squashfs
Date: Fri, 14 Aug 2026 02:37:19 +0000
Message-ID: <552280.c5288767596@nixpkgs.nixlore.dev>
In-Reply-To: <552280@nixpkgs.nixlore.dev>
References: <552280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552280#issuecomment-5288767596
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somewhat related: #537940 though in that instance it was realistically a bug in mtools because directory order should be normalized. When it comes to *hard links*, I'm not quite so sure upstream systemd is going to agree that it's repart's job to care about that. It's probably worth raising an issue upstream and seeing what they think. Obviously NixOS *does* need to care about that, because the nix store model just *does not* make any guarantees about hard links in the store, so we have to be ready for anything. If upstream thinks it makes sense for repart to avoid making hardlinks, then great, we can just get an upstream fix. Otherwise yea we'll need to do something to make sure the NixOS module takes care of it.

/cc @nikstur, @WilliButz
