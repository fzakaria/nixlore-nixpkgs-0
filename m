From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libx11: fix libxcb not being in propagatedBuildInputs
Date: Wed, 06 Aug 2025 14:29:44 +0000
Message-ID: <431322.c3160424127@nixpkgs.nixlore.dev>
In-Reply-To: <431322@nixpkgs.nixlore.dev>
References: <431322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431322#issuecomment-3160424127
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok i looked a bit into which xorg libraries require which and for example `trapproto.pc` from xorgproto requires libxt
however `trapproto.pc` is just one of 39 pkg-config files in xorgproto

so you're right

for libraries that provide multiple `pc` files, dependencies that are only part of some of these pc files should probably not be propagated
