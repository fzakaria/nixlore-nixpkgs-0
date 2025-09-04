From: "ttrssreal" <ttrssreal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: fix gpu acceleration
Date: Thu, 04 Sep 2025 05:04:22 +0000
Message-ID: <439068.c3251884434@nixpkgs.nixlore.dev>
In-Reply-To: <439068@nixpkgs.nixlore.dev>
References: <439068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439068#issuecomment-3251884434
X-GitHub-Login: ttrssreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the way i did it was kinda jank but,
> 
>     1. clone https://github.com/Gold872/elastic-dashboard
> 
>     2. enter devshell
> 
> 
> ```
> {
>   flutter,
>   mkShell,
>   jdk17,
>   gcc15,
>   python314,
> }:
> mkShell {
>   buildInputs = [
>     flutter
>     jdk17
>     python314
>   ];
> 
>   stdenv.cc = gcc15;
> 
>   shellHook = "zsh";
> }
> ```
> 
>     3. run `flutter build web`
> 
>     4. run `cd build/web && python3 ./start_elastic.py`
> 
>     5. open another terminal and run `Ladybird http://localhost:5806/ `
> 
>     6. repeat step 5 till flutter decides to actually add the canvas (idk why this happens)
>        it also only happens after futter automatically bumps some versions in pubspec.lock

Hm, couldn't seem to get it to happen, do you want to test #440054? See if that helps
