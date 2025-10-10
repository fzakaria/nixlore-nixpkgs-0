From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sdrangel: fix build
Date: Fri, 10 Oct 2025 18:25:51 +0000
Message-ID: <449871.c3391700187@nixpkgs.nixlore.dev>
In-Reply-To: <449871@nixpkgs.nixlore.dev>
References: <449871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449871#issuecomment-3391700187
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I swear I've read `3.5` :fearful:, changed it now, good catch!

> And patches are preferred over cmake flags, but I am fine with both.

Yeah I've read that but I think I had valid reasons to directly set the cmake flag from the derivation:
- `aptdec`'s upstream repository is archived so I couldn't open a PR and use it as a patch
-  using the latest `dab_lib` version it appears to already build against cmake 4, but bumping it made `sdrangel` to not build. `dab_lib` is used only by `sdrangel` in nixpkgs, so I believe that the optimal thing would be waiting for `sdrangel` to build against its latest version and then update it in nixpkgs (and remove my cmake flag)
- `mbelib`'s upstream repository seems to be abandoned (last commit from 6 year ago) and unanswared PRs and issues. So here too I don't think it's worht opening a PR and using it in nixpkgs as patch.

For these 3 packages I may still write patches to put in nixpkgs or use `substituteInPlace` but honestly I preferred as I did. If someone with more authority and/or experience tells me to do differently, I will do differently.
