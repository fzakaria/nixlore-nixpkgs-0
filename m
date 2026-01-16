From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wpewebkit: init at 2.50.4
Date: Fri, 16 Jan 2026 13:44:39 +0000
Message-ID: <449108.c3760086468@nixpkgs.nixlore.dev>
In-Reply-To: <449108@nixpkgs.nixlore.dev>
References: <449108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449108#issuecomment-3760086468
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes. the browser/launcher: [igalia/cog](https://github.com/igalia/cog), [web-platform-tests.org/running-tests/wpewebkit_minibrowser.html](https://web-platform-tests.org/running-tests/wpewebkit_minibrowser.html), [Igalia/meta-webkit](https://github.com/Igalia/meta-webkit), and the GNU/Emacs program.

I know some consumers exist. I am asking if **you** want to use any of them or perhaps are developing your own privately.

- We actually [had cog packaged previously](https://github.com/NixOS/nixpkgs/commit/b737d1fcdf350b68dda0a602936b55c47b878ec9) but it just bitrotted so I assumed nobody used it.
- The minibrowser is mostly meant for developers when testing their webkit changes. Also, it probably does not make sense to include it in the `out` output – maybe use `outputBin = "dev"` to keep it for testing after updates.
- meta-webkit looks more like a recipe for building a webkit based project, not a concrete program, and would likely be replaced by a set of Nix expressions, including this one.
- Not sure what you mean by emacs, AFAICT, it only has [broken support for webkitgtk](https://github.com/emacs-mirror/emacs/blob/6287637ccd9f66a219844231380ab9873d049c6e/configure.ac#L4461).


I have also encountered [overlay support in GStreamer](https://base-art.net/Articles/web-overlay-in-gstreamer-with-wpewebkit/), which is most compelling to me so far but again, until someone actually needs it, I am wary of dedicating resources to building another browser instance.
