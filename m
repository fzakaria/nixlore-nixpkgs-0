From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.superbol-studio-oss: 1.0.0 -> 1.1.0
Date: Wed, 09 Dec 2026 06:37:21 +0000
Message-ID: <594848.c7542694586@nixpkgs.nixlore.dev>
In-Reply-To: <594848@nixpkgs.nixlore.dev>
References: <594848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594848#issuecomment-7542694586
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> package lock was re-added recently, [OCamlPro/superbol-studio-oss@f00f6ba](https://github.com/OCamlPro/superbol-studio-oss/commit/f00f6ba6917d733115b67146ee180b190ca508c2)
> 
> I guess we can remove the package-lock.json when updating it to the next released version. Or does an unstable bump make sense here?

Problem is that they have changed a dependency since 1.1.0 and adding it back, so it's a different `package-lock.json`. Otherwise, I'd just cherry-pick the addition of the package-lock.json. I'd lean away from an unstable version, as it seems to add new commands and do more. I'd prefer to stick to the signposted releases instead of pulling in everything just for something we can avoid for now, and remove in the next release. I've added a comment noting that we will delete this upon the 1.1.1 release, when the package-lock is back.
