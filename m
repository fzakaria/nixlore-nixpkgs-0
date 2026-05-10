From: "kpine" <kpine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scantpaper: init at 3.0.6
Date: Sun, 10 May 2026 00:32:19 +0000
Message-ID: <504660.c4414049823@nixpkgs.nixlore.dev>
In-Reply-To: <504660@nixpkgs.nixlore.dev>
References: <504660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504660#issuecomment-4414049823
X-GitHub-Login: kpine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> found the fix:
> 
> ```
>   preFixup = ''
>     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
>   '';
> ```
> 
> you may also remove pytest-sugar, it is only for pretty printing

I was having the same issue with nixos-unstable and this fixed it for me, but I also set

```nix
  dontWrapGApps = true;
```

as mentioned in the [docs](https://nixos.org/manual/nixpkgs/unstable/#ssec-gnome-common-issues-double-wrapped) and [seen](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20buildPythonApplication%20AND%20dontWrapGApps%20language%3ANix&type=code&l=Nix) in many other Python GNOME applications.
