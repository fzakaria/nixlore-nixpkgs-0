From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luaossl: mark broken for lua 5.5
Date: Sun, 10 May 2026 15:32:11 +0000
Message-ID: <517070.c4415658071@nixpkgs.nixlore.dev>
In-Reply-To: <517070@nixpkgs.nixlore.dev>
References: <517070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517070#issuecomment-4415658071
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I completely agree with you that marking it as broken is easier for us to maintain. But since this patch is external, I think conceptually it's the same thing as toggling a `fetchpatch` which IMO isn't much harder than setting `broken = true`.

On the other hand, if you look closer to the patch it's just updating the list of supported lua versions to support lua 5.5. From my point of view it's no difference from the cmake/boost patches we do and much more benign than the newer-gcc-version patches where we usually have to touch code. Every major distro does this and if we really disallow such practice I guess we would throw thousands of packages out of nixpkgs.

Even if we only talk about lua packages there is an existing patch `luuid.patch` in the same directory that adds support to an older lua version, and it actually touches code.

So I feel you are applying a different standard here. Could you elaborate a bit more about the reasoning? No offense. I'm perfectly ok with whatever resolution this comes out. I just want to be clear about the policy (or lack of).
