From: "nappairam" <nappairam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpclient: 2.6.5 -> 3.0.5
Date: Sun, 18 Oct 2026 14:59:41 +0000
Message-ID: <573002.c6251391767@nixpkgs.nixlore.dev>
In-Reply-To: <573002@nixpkgs.nixlore.dev>
References: <573002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573002#issuecomment-6251391767
X-GitHub-Login: nappairam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@booxter I had given it a try today and auth fails similar to my previous [issue](https://github.com/NixOS/nixpkgs/pull/533262).

I let claude debug it and it found there is an upstream change which causes it.

I needed to add the following to make auth work again
```
# ~/.config/niri-mimeapps.list  (XDG_CURRENT_DESKTOP=niri, so this outranks ~/.config/mimeapps.list)
[Default Applications]
x-scheme-handler/globalprotectcallback=gpgui.desktop
```

But it is an upstream change and not the packaging issue.
And after adding this line, gpclient worked as usual.
