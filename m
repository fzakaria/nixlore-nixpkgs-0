From: "dividebysandwich" <dividebysandwich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sdroxide: init at 1.5.0
Date: Sun, 23 Aug 2026 23:01:03 +0000
Message-ID: <555859.c5388959406@nixpkgs.nixlore.dev>
In-Reply-To: <555859@nixpkgs.nixlore.dev>
References: <555859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555859#issuecomment-5388959406
X-GitHub-Login: dividebysandwich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heya, v1.5.0 just dropped btw.

I think the error message might be related to https://github.com/NixOS/nixpkgs/pull/544495
You could also disable the VNNI path but I doubt this is the right way to go about this as most likely causing a performance hit. I don't suppose upgrading LLVM is an option?

There's gonna be more trouble down the road though: sdroxide vendors in rade_c, rtl_433 and faad2 which will need to be fetched. RADE downloads mid-build and these will probably have to be pre-fetched. RADE also needs cmake and the whole autoconf/automake shebang, and there's probably more stuff I forgot. Lastly, the gui libraries are dlopening vulkan-loader, libgl, libxkbcommon and wayland.
