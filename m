From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: fix build on microblaze
Date: Thu, 29 Oct 2026 18:37:45 +0000
Message-ID: <580426.c6505244530@nixpkgs.nixlore.dev>
In-Reply-To: <580426@nixpkgs.nixlore.dev>
References: <580426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580426#issuecomment-6505244530
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, the reason glibc's `PIE_UNSUPPORTED` seems to be failing is because it doesn't correctly set `-no-pie` in the link flags because `configure` thinks that PIE is not the default:
```
checking whether -fPIE is default... no
```
Activating [this line](https://sourceware.org/git/?p=glibc.git;a=blob;f=Makeconfig;h=a91a5c81a42470500c8765517d2040a1a880fa7d;hb=HEAD#l505) manually via `makeFlags` does the trick.

Since I can't find another package where PIE fails on MicroBlaze, I'm revising my original suggestion that this should be a GCC-wide default.
