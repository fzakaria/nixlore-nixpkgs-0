From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: add glib-networking
Date: Wed, 25 Mar 2026 08:35:09 +0000
Message-ID: <502940.r4004912219@nixpkgs.nixlore.dev>
In-Reply-To: <502940@nixpkgs.nixlore.dev>
References: <502940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502940#pullrequestreview-4004912219
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> i am getting the error Load Failed

I see.

> might i ask what de you used

I'm using GNOME. Both the [tauri](https://github.com/NixOS/nixpkgs/blob/d4fb0d80e14a26bfde150b85f5a795328aa95803/doc/hooks/tauri.section.md) and [gnome](https://github.com/NixOS/nixpkgs/blob/d4fb0d80e14a26bfde150b85f5a795328aa95803/doc/languages-frameworks/gnome.section.md#gio-modules-ssec-gnome-gio-modules) docs say that `glib-networking` should be added for networking.

It seems that on GNOME you don't need to add this dependency since it's already included:

```
$ echo $GIO_EXTRA_MODULES | tr ':' '\n' | grep glib-networking
/nix/store/9gqy276f8g3agz1spq470l61z8ps0vqx-glib-networking-2.80.1/lib/gio/modules
/nix/store/9gqy276f8g3agz1spq470l61z8ps0vqx-glib-networking-2.80.1/lib/gio/modules
/nix/store/9gqy276f8g3agz1spq470l61z8ps0vqx-glib-networking-2.80.1/lib/gio/modules
```

Tracing this back further, on my system it's enabled by [this option](https://search.nixos.org/options?channel=unstable&query=services.gnome.glib-networking.enable&show=services.gnome.glib-networking.enable) and specifically by the [gnome module](https://github.com/NixOS/nixpkgs/blob/d4fb0d80e14a26bfde150b85f5a795328aa95803/nixos/modules/services/desktop-managers/gnome.nix#L380).

> so i can try that out later maybe i will look that when i have time later

You don't have to because you'll very likely find the same results, but feel free if you're curious or wanna confirm.

Thanks for the PR, looks good to me!

Reviewed-by: eljamm <eljamm@users.noreply.github.com>
