From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: `wayland-client` linked in executable is incompatible with Mesa driver in NixOS
Date: Mon, 13 Oct 2025 20:19:14 +0000
Message-ID: <451770.c3398938585@nixpkgs.nixlore.dev>
In-Reply-To: <451770@nixpkgs.nixlore.dev>
References: <451770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451770#issuecomment-3398938585
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That is a known ABI break in upstream libwayland.

What do you mean? To my knowledge, it's just a new API that Mesa is eager to use.

> Nothing we can do here, really.

Would it be posssible to manually compile in the fallback? I.e. make `mesa` support older `wayland-client` versions? Mesa hasn't done anything wrong here because it conditionally depends on `wayland-client` having it. We're kind of enabling this to happen by having two versions of wayland-client in the same closure.

https://gitlab.freedesktop.org/mesa/mesa/-/blob/fb8f0794ea6e9ae6fce96570c5259bbf1fb54924/meson.build#L2017-2022
