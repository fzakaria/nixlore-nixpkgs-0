From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sc-controller_1: init at 1.1.0
Date: Mon, 30 Nov 2026 11:27:43 +0000
Message-ID: <595005.c7277057930@nixpkgs.nixlore.dev>
In-Reply-To: <595005@nixpkgs.nixlore.dev>
References: <595005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595005#issuecomment-7277057930
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See [#581441 (comment)](https://github.com/NixOS/nixpkgs/pull/581441#issuecomment-6747290036)

@rnhmjoj Could you please give it a try with the latest changes? They should fix the WM_CLASS (it was caused by our double wrapping, not upstream). Could you also give me more details about your setup:

- which WM, X11 or Wayland and with or without a compositor?
- was "dialog windows" the editors and Settings, the main window, or the on-screen menu and keyboard?
- which theme looked broken, and how?
- if I send a patch upstream, do you prefer to wait and update directly (unknown how long it will take, unless we apply the patch here first) or would you prefer to keep both versions until we can drop the old one?

My setup is KDE Plasma 6.8 on Wayland and I couldn't reproduce any of the issues there (tested without a controller). With X11 and i3 I could reproduce some of them: the on-screen menu, keyboard and messages get tiled, and the main window gets tiled and stretched, while the editors and Settings dialogs do float.

I was able to fix the on-screen windows positioning on X11 with a patch to upstream code (upstream said in [C0rn3j/sc-controller#188](https://github.com/C0rn3j/sc-controller/issues/188) they would accept a PR for it). But that probably still does not fix all issues you are facing in your setup.

So I am leaning more towards keeping both versions for now, until the remaining issues are fixed upstream, because 1.1.0 does work and has improvements for certain setups. I'd like your opinion.
