From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wrappers: migrate to use overlayfs
Date: Mon, 23 Nov 2026 01:47:21 +0000
Message-ID: <570566.c7089418825@nixpkgs.nixlore.dev>
In-Reply-To: <570566@nixpkgs.nixlore.dev>
References: <570566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570566#issuecomment-7089418825
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrimmTheShrimp and I discussed a bunch of problems this has a while ago, but whether any of them matter isn't necessarily clear.

- It doesn't work at all when the target program is a `makeShellWrapper`, because you can't have setuid / file caps on interpreted scripts.
- The file cap stuff won't work when the target program is *any* kind of wrapper, like `makeBinaryWrapper`, because the exec the wrapper will do will drop the caps. So you'd have to either do the same ambient cap hack we're trying to get rid of or something much fancier.
- `argv0` and `/proc/self/exe` won't point into the actual store path, which some programs seem to care about. Like I think we found that virtualbox relies on seeing that `/proc/self/exe` points into its store path for some reason?
- We'd have to use features from relatively recent kernels to make this work in unprivileged containers.
