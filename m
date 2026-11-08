From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Dux Labs suite: rename from Dank Linux, update packages to 2.0.0, rename packages
Date: Sun, 08 Nov 2026 03:28:26 +0000
Message-ID: <576876.c6716716274@nixpkgs.nixlore.dev>
In-Reply-To: <576876@nixpkgs.nixlore.dev>
References: <576876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576876#issuecomment-6716716274
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I understand that upstreams now requires go 1.27 and `buildGoModule` is still on 1.26, but according to [Go toolchain/builder upgrade policy](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/go/README.md#go-toolchainbuilder-upgrade-policy) doesn't it more preferable to use `buildGoLatestModule` until the build is broken then we pin the version?
> 
> Honestly, it was a blind decision based on the upstream update, but you're right that `buildGoLatestModule` should be used. I'll consider that on the next DMS release :)

I re-examined how the Go toolchain is maintained in nixpkgs, and I think it may still be better to use a pinned version.
The issue is that new Go toolchain versions are backported to stable branches as version-specific attributes, while the unversioned aliases (`go`, `go_latest`, `buildGoModule`, and `buildGoLatestModule`) remain unchanged. Therefore, if we need to backport future updates to these packages during later maintenance, using these aliases could cause them to be built with an older Go version than the updates requires.
References:
https://github.com/NixOS/nixpkgs/pull/556082
https://github.com/NixOS/nixpkgs/pull/559681
