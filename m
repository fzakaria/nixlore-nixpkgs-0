From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish: fix cross-compilation
Date: Fri, 11 Sep 2026 22:17:26 +0000
Message-ID: <562388.r5183857498@nixpkgs.nixlore.dev>
In-Reply-To: <562388@nixpkgs.nixlore.dev>
References: <562388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562388#pullrequestreview-5183857498
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`buildPackages` is not the correct package set to pull this from, as it is `build->host`. 

Splicing does most of this for you, so you do not need to specify the linker flags or package set as you do here. You don't even really need to gate it behind cross as build->build == build->host in native comp. The only thing you do need to manually specify the package set for is the build->build C compiler. Then also do not forget pkg-config for build->build.
