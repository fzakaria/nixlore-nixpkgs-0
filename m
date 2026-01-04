From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbluray: enable all features by default
Date: Sun, 04 Jan 2026 00:02:52 +0000
Message-ID: <469552.c3707461684@nixpkgs.nixlore.dev>
In-Reply-To: <469552@nixpkgs.nixlore.dev>
References: <469552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469552#issuecomment-3707461684
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to be fine for x86_64-linux. i notice it regresses `nix-build -A pkgsStatic.libbluray` though (fails eval). one of these packages is dragging in linux-pam, probably just need to find which one and condition the corresponding feature on `lib.meta.availableOn stdenv.hostPlatform $myBuildInput`
