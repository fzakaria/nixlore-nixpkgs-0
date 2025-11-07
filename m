From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinyemu: fix build
Date: Fri, 07 Nov 2025 15:22:09 +0000
Message-ID: <458195.r3434633911@nixpkgs.nixlore.dev>
In-Reply-To: <458195@nixpkgs.nixlore.dev>
References: <458195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458195#pullrequestreview-3434633911
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Fixes the build on `x86_64-linux`.

Looking at curl:
```C
/*
 * This header file should not really need to include "curl.h" since curl.h
 * itself includes this file and we expect user applications to do #include
 * <curl/curl.h> without the need for especially including multi.h.
 *
 * For some reason we added this include here at one point, and rather than to
 * break existing (wrongly written) libcurl applications, we leave it as-is
 * but with this warning attached.
 */
#include "curl.h"
```
https://github.com/curl/curl/blob/9d1acd048c75b24d56d5131cc12f907e37f0bd8f/include/curl/multi.h#L42-L51

So switching this include around is certainly the more proper way to fix this. I don't quite understand why the build was broken before though, it should be identical... But who am i to question the C preprocessor...

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
