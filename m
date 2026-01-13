From: "chitochi" <chitochi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-chickadee: ensure `chickadee` binary can resolve dynamic libaries via `LD_LIBARY_PATH`
Date: Tue, 13 Jan 2026 21:14:39 +0000
Message-ID: <478696.rc2688145917@nixpkgs.nixlore.dev>
In-Reply-To: <478696.rc2678986634@nixpkgs.nixlore.dev>
References: <478696@nixpkgs.nixlore.dev> <478696.rc2678986634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478696#discussion_r2688145917
X-GitHub-Login: chitochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guile-chickadee/package.nix b/pkgs/by-name/gu/guile-chickadee/package.nix

hi!
```shell
$ git checkout 4e981782ed4eb3adc047351a16821059154b50a1
$ nix run .#guile-chickadee -- -v
Chickadee 0.10.0
Copyright (C) 2023 David Thompson and Chickadee contributors
Licensed under Apache 2.0 <https://www.apache.org/licenses/LICENSE-2.0>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.

$ git checkout 556d3eb4fdec42e5218c0d466b498c9b54682b8b
$ nix run .#guile-chickadee -- -v
Backtrace:
In ice-9/boot-9.scm:
  3943:23 19 (_)
   3431:4 18 (define-module* _ #:filename _ #:pure _ #:version _ # _ …)
  3444:24 17 (_)
   222:29 16 (map1 (((chickadee data array-list)) ((chickadee # …)) …))
   222:17 15 (map1 (((chickadee graphics gl)) ((chickadee math #)) …))
  3349:17 14 (resolve-interface (chickadee graphics gl) #:select _ # …)
In ice-9/threads.scm:
    399:8 13 (_ _)
In ice-9/boot-9.scm:
  3275:13 12 (_)
In ice-9/threads.scm:
    399:8 11 (_ _)
In ice-9/boot-9.scm:
  3564:20 10 (_)
   2858:4  9 (save-module-excursion #<procedure 7f247d7eb420 at ice-…>)
  3584:26  8 (_)
In unknown file:
           7 (primitive-load-path "chickadee/graphics/gl" #<procedur…>)
In ice-9/boot-9.scm:
  3943:23  6 (_)
   3431:4  5 (define-module* _ #:filename _ #:pure _ #:version _ # _ …)
  3444:24  4 (_)
   222:29  3 (map1 (((srfi srfi-4)) ((system foreign) #:select #) # …))
   222:29  2 (map1 (((system foreign) #:select (#)) ((gl)) ((gl …)) …))
   222:17  1 (map1 (((gl)) ((gl runtime)) ((gl low-level) # #<p…>) …))
   3352:6  0 (resolve-interface (gl) #:select _ #:hide _ #:prefix _ # …)

ice-9/boot-9.scm:3352:6: In procedure resolve-interface:
no code for module (gl)
```
i am not sure why, but this change seems to break `chickadee -v` :crying_cat_face:
