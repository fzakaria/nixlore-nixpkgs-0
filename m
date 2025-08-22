From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_{24,25}: Fully bootstrap from source on supported platforms
Date: Fri, 22 Aug 2025 01:55:18 +0000
Message-ID: <435345.c3212751417@nixpkgs.nixlore.dev>
In-Reply-To: <435345@nixpkgs.nixlore.dev>
References: <435345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435345#issuecomment-3212751417
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On which statement? I made several. Also, elaborating on why you disagree would be helpful for a discussion.

All of it, I don't consider any of this to be an improvement. I prefer what we have currently, consistent bootstrap on all platforms and separate files for releases. Also prefer not needing gccgo.

I expect trying distpack again would also be easier without this PR. https://github.com/NixOS/nixpkgs/commit/1ee50a29288f768c55211963be8040671814986d (and wouldn't need to maintain a non-distpack version for the source bootstrap.)
___

Seems there is something wrong with cross.

With this pr:
```
❯ nix-instantiate --eval --strict -A pkgsCross.riscv64.skopeo.GOARCH
"amd64"
```
Without:
```
❯ nix-instantiate --eval --strict -A pkgsCross.riscv64.skopeo.GOARCH
"riscv64"
```
