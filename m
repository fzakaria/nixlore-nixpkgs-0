From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shotcut: Fails to launch
Date: Mon, 22 Jun 2026 23:58:52 +0000
Message-ID: <533958.c4774230055@nixpkgs.nixlore.dev>
In-Reply-To: <533958@nixpkgs.nixlore.dev>
References: <533958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533958#issuecomment-4774230055
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem, I found the Fatal Error on Nvidia Graphics driver against x11 symbols, and I see the malloc family of symbols that were removed in glibc 2.34, I would recommend updating your graphics driver since it is still trying to link them.

``` 
      9196:	/nix/store/rfacrwa133a0xibh0qig0lrva3n51bhz-nvidia-x11-595.71.05/lib/libnvidia-eglcore.so.595.71.05: error: symbol lookup error: undefined symbol: ErrorF (fatal)
      9196:	/nix/store/rfacrwa133a0xibh0qig0lrva3n51bhz-nvidia-x11-595.71.05/lib/libnvidia-eglcore.so.595.71.05: error: symbol lookup error: undefined symbol: __malloc_hook (fatal)
      9196:	/nix/store/rfacrwa133a0xibh0qig0lrva3n51bhz-nvidia-x11-595.71.05/lib/libnvidia-eglcore.so.595.71.05: error: symbol lookup error: undefined symbol: __realloc_hook (fatal)
      9196:	/nix/store/rfacrwa133a0xibh0qig0lrva3n51bhz-nvidia-x11-595.71.05/lib/libnvidia-eglcore.so.595.71.05: error: symbol lookup error: undefined symbol: __free_hook (fatal)
      9196:	/nix/store/rfacrwa133a0xibh0qig0lrva3n51bhz-nvidia-x11-595.71.05/lib/libnvidia-eglcore.so.595.71.05: error: symbol lookup error: undefined symbol: __memalign_hook (fatal)
```
