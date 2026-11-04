From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackmagic: update source repo
Date: Wed, 04 Nov 2026 23:21:02 +0000
Message-ID: <582984.c6644860685@nixpkgs.nixlore.dev>
In-Reply-To: <582984@nixpkgs.nixlore.dev>
References: <582984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582984#issuecomment-6644860685
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please double check if the hashes are unchanged, otherwise LGTM.

I do believe that they are unchanged, checks below.

For `libopencm3` source:
```nix
nix-repl> :b legacyPackages.x86_64-linux.fetchFromGitHub { owner = "libopencm3"; repo = "libopencm3"; rev = "8a96a9d95a8e5c187a53652540b25a8f4d73a432"; hash = "";}
error: hash mismatch in fixed-output derivation '/nix/store/sr3hwy0d1phch6f2yl98i60fzw249xrs-source.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-PylP95hpPeg3rqfelHW9qz+pi/qOP60RfvkurxbkWDs=
[0 built (1 failed), 52.1 MiB DL]

nix-repl> :b legacyPackages.x86_64-linux.fetchFromCodeberg { owner = "blackmagic-debug"; repo = "libopencm3"; rev = "8a96a9d95a8e5c187a53652540b25a8f4d73a432"; hash = "";}
error: hash mismatch in fixed-output derivation '/nix/store/g28waqln93ghiv3s9q39z322xzfmcvqd-source.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-PylP95hpPeg3rqfelHW9qz+pi/qOP60RfvkurxbkWDs=
[0 built (2 failed), 52.1 MiB DL]
```

For the `blackmagic` source:
```nix
nix-repl> :b legacyPackages.x86_64-linux.fetchFromGitHub { owner = "blackmagic-deb
ug"; repo = "blackmagic"; rev = "v2.0.0"; hash = "";}
error: hash mismatch in fixed-output derivation '/nix/store/04z0ds8fpj93p2ihay77vnhin0aklzif-source.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-JbPeN0seSkxV2uZ8BvsvjDUBMOyJu2BxqMgNkhLOiFI=
[0 built (3 failed), 52.1 MiB DL]

nix-repl> :b legacyPackages.x86_64-linux.fetchFromCodeberg { owner = "blackmagic-debug"; repo = "blackmagic"; rev = "v2.0.0"; hash = "";}
error: hash mismatch in fixed-output derivation '/nix/store/f288hishy75p2lq0zdhy8xfzc7a0wyjv-source.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-JbPeN0seSkxV2uZ8BvsvjDUBMOyJu2BxqMgNkhLOiFI=
[0 built (4 failed), 52.1 MiB DL]
```
