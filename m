From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_{26,27}: stop misusing build script environment variables
Date: Wed, 28 Oct 2026 21:44:31 +0000
Message-ID: <565635.c6481436543@nixpkgs.nixlore.dev>
In-Reply-To: <565635@nixpkgs.nixlore.dev>
References: <565635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635#issuecomment-6481436543
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we know what files are causing the incorrect refs ([some assorted `.go` files](https://github.com/NixOS/nixpkgs/pull/565635#discussion_r4117349567)); i wonder if we can just postprocess them and/or patch the compiler to switch those for generic references to `"cc"` and `"c++"`, and then `disallowedReferences` them? that's probably strictly better behavior in all cases, not just cross imo.
