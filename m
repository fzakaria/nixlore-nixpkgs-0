From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prefetch-npm-deps: support file: scheme for dependencies
Date: Wed, 11 Mar 2026 02:30:34 +0000
Message-ID: <484423.c4035768438@nixpkgs.nixlore.dev>
In-Reply-To: <484423@nixpkgs.nixlore.dev>
References: <484423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484423#issuecomment-4035768438
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Took longer than expected because I was having an unexpected cache miss, thus npm was failing to resolve dependencies. Turns out it seems to be a bug in the version of npm bundled with Node 24.13.0, as it works fine with Node 22.22.0, 22.14.0, and 25.8.0. Regardless, it always seems to work when setting `npmDepsFetcherVersion = 2`, which also removes the requirement for `makeCacheWritable = true;`.
