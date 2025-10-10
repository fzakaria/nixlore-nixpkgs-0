From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fpattern: add darwin support
Date: Fri, 10 Oct 2025 16:19:01 +0000
Message-ID: <450538.c3391022521@nixpkgs.nixlore.dev>
In-Reply-To: <450538@nixpkgs.nixlore.dev>
References: <450538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450538#issuecomment-3391022521
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Love that you're working on the port of fallout. :)
> 
> I am currently unable to build on darwin:

Yes, this is missing to work on darwin:
```
  preBuild = ''
    # Apply the Darwin/Unix fix to fpattern.c
    substituteInPlace fpattern.c \
      --replace-fail \
      '#if defined(unix) || defined(_unix) || defined(__unix)' \
      '#if defined(unix) || defined(_unix) || defined(__unix) || defined(__APPLE__)'
  '';
```
However I am refactoring it to follow the review suggestions.
