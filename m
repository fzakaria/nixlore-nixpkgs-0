From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] audit: 4.1.0 -> 4.1.1, enable uring support and bash completions
Date: Thu, 31 Jul 2025 14:05:50 +0000
Message-ID: <429438.c3140113802@nixpkgs.nixlore.dev>
In-Reply-To: <429438@nixpkgs.nixlore.dev>
References: <429438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429438#issuecomment-3140113802
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, seems there are new musl issues:
```
audit> libaudit.c: In function 'get_progname':
audit> libaudit.c:130:42: error: implicit declaration of function 'basename' [-Wimplicit-function-declaration]
audit>   130 |                         strcpy(progname, basename(progname));
audit>       |                                          ^~~~~~~~
audit> libaudit.c:130:42: error: passing argument 2 of 'strcpy' makes pointer from integer without a cast [-Wint-conversion]
audit>   130 |                         strcpy(progname, basename(progname));
audit>       |                                          ^~~~~~~~~~~~~~~~~~
audit>       |                                          |
audit>       |                                          int
```
I'll investigate.
