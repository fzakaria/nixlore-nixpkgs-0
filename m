From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: enable strictDeps, rework mirrorsFile
Date: Tue, 25 Aug 2026 17:47:05 +0000
Message-ID: <552662.c5414402728@nixpkgs.nixlore.dev>
In-Reply-To: <552662@nixpkgs.nixlore.dev>
References: <552662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552662#issuecomment-5414402728
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It does suggest that we may split $curlOpts and $NIX_CURL_FLAGS in a more robust way.

IIRC, ShellCheck would suggest using `readarray` in this case.
Still, I think the usual expansion is okay for individual packages as long as it's morally correct.
Since `stdenv` provides a `builder` hack to provide Bash builder scripts with `$stdenv/setup` sourcing, we could also use the `concatTo` bash helper.
