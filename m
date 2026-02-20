From: "Acture" <Acture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Fri, 20 Feb 2026 18:42:30 +0000
Message-ID: <452306.c3936502821@nixpkgs.nixlore.dev>
In-Reply-To: <452306@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#issuecomment-3936502821
X-GitHub-Login: Acture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The adapter had two issues for me:
> 
> * `-nostdlibinc` was missing in the arguments that needs to be removed
> * Arguments read in from files (the `@filename` thing) have all commas escaped (these can occur for example with `-Wl`. Either these need to be unescaped or written out again to a file.

I've updated the wrapper to explicitly filter -nostdlibinc, and rewrite @file arguments to a tmp file. 
Seems to work fine with my local test. Could you take another look?
