From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polari: 49.0 -> 50.0
Date: Wed, 12 Aug 2026 20:38:33 +0000
Message-ID: <526783.r4920922632@nixpkgs.nixlore.dev>
In-Reply-To: <526783@nixpkgs.nixlore.dev>
References: <526783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526783#pullrequestreview-4920922632
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> * Port thumbnailer to GTK4 [Florian; !375]

The thumbnailer is currently broken because of this:

```
$ result/share/polari/thumbnailer.js https://nixos.org /tmp/thumb.png

(gjs:2608968): Gjs-CRITICAL **: 22:29:44.560: JS ERROR: Error: Requiring WebKit, version 6.0: Typelib file for namespace 'WebKit', version '6.0' not found
require@resource:///org/gnome/gjs/modules/esm/gi.js:16:28
@gi://WebKit:3:25

(gjs:2608968): Gjs-CRITICAL **: 22:29:44.560: Module file:///nix/store/xmhf6ldzpdwii618z27mp42qsik4c22i-polari-50.0/share/polari/.thumbnailer.js-wrapped threw an exception
```

https://gitlab.gnome.org/GNOME/polari/-/commit/0a1755745206d2e4b672a0573ef5344a8a039654

I guess this means we can remove the `gtk3` dependency and replace `webkitgtk_4_1` with `webkitgtk_6_0`.
