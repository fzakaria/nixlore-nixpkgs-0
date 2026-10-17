From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sshd: default UsePAM to null when PAM isn't built-in
Date: Sat, 17 Oct 2026 12:50:13 +0000
Message-ID: <570978.c6234084554@nixpkgs.nixlore.dev>
In-Reply-To: <570978@nixpkgs.nixlore.dev>
References: <570978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570978#issuecomment-6234084554
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context, the only real issue with the current approach is log noise.
Every connection logs `Unsupported option UsePAM`.
Needing to manually set `UsePAM=null` isn't much of an issue.

I did do a sweep of other distros to see what they do.
Only Gentoo ties `UsePAM` to whether PAM was built in.

So given the concerns of potential lockouts, it's probably not worth tweaking the defaults.
