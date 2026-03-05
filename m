From: "mvdan" <mvdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cue: ldflags version injection is now a no-op
Date: Thu, 05 Mar 2026 09:38:46 +0000
Message-ID: <496528.c4003729447@nixpkgs.nixlore.dev>
In-Reply-To: <496528@nixpkgs.nixlore.dev>
References: <496528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496528#issuecomment-4003729447
X-GitHub-Login: mvdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't aware that VCS directories caused reproducibility issues. It seems to me like this is a general issue with Go; since https://github.com/golang/go/issues/50603 was resolved, it's becoming increasingly common for Go programs to use that stamped module version without hacks like a linker flag or a hard-coded version string. For another example, see https://github.com/FiloSottile/age/commit/20eba7e285b49b288c2ae8ade043f57bbd821d0c.

So I'm wondering what would a generic solution for Go builds look like, because it should probably be used for most Go builds in Nix. One approach would be to keep the git VCS with just the necessary git commit and tag, like https://github.com/tianon/gosu/pull/155. Is that what your first PR does? Because for a build of a git tag, all the info that is collected is:
* The tag name
* The commit hash
* The timestamp (of the commit or the tag, not sure - not as important)
* The "dirty" bit
