From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mslicer: fix startup on X11
Date: Wed, 24 Dec 2025 13:11:35 +0000
Message-ID: <473732.c3689760703@nixpkgs.nixlore.dev>
In-Reply-To: <473732@nixpkgs.nixlore.dev>
References: <473732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473732#issuecomment-3689760703
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I don't know really. The core issue seems to be `winit` doing `dlopen` and if you have bare bones desktop then it won't find things like `libX11.so` at runtime.

https://github.com/emilk/egui/discussions/1587 says that setting `LD_LIBRARY_PATH` is enough so I've tried with some `makeWrapper` hooks (and no `NIX_LDFLAGS`) but that doesn't seem to work, though at least panics with different error (`RequestDeviceError` I believe).

Also seems like you may need additional stuff depending on what you run on top of winit? I've tried a couple other rust gui apps in nixpkgs and `ukmm` works just fine for me and they do exactly the `NIX_LDFLAGS` that were here (without x11 stuff) and `hyperspeedcube` does `pathelf` to add `vulkan-loader` and `libGL` which seems equivalent to the `NIX_LDFLAGS` trick.

I'll look a bit into it, I'd love to have a postfix hook that can just do it, I don't think we should set `NIX_LDFLAGS` for that manually
