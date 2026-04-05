From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: enable fortify when using clang
Date: Sun, 05 Apr 2026 08:22:00 +0000
Message-ID: <506853.c4188520940@nixpkgs.nixlore.dev>
In-Reply-To: <506853@nixpkgs.nixlore.dev>
References: <506853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506853#issuecomment-4188520940
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dug into the crash with GCC. It's on `src/userfunc.c:3107`, which looks like `STRCPY(name, "000");`, so it's literally the thing that the comment in `src/configure.ac` says that was introduced in gcc 4.0. That `name` var is defined as `char_u *name` but it's assigned to from a trailing array field of size `[1]` (with a comment saying the usage of `name` is to try to avoid compilers doing bounds-checking on the array size). I don't know why GCC isn't treating this as a flexible array member and adding `-fno-strict-flex-arrays` doesn't do anything either.
