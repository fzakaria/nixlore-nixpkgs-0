From: "aSapien" <aSapien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pango: pango crashes on macOS when an emoji is entered into a text field
Date: Mon, 02 Mar 2026 20:17:38 +0000
Message-ID: <495186.c3986693942@nixpkgs.nixlore.dev>
In-Reply-To: <495186@nixpkgs.nixlore.dev>
References: <495186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495186#issuecomment-3986693942
X-GitHub-Login: aSapien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c I'm not sure which fix you're referring to, but I was able to confirm that applying the patch no longer crashes my Emacs. 

Here's the overlay I used locally:

```
(final: prev: {
  pango = prev.pango.overrideAttrs (old: {
    # https://gitlab.gnome.org/GNOME/pango/-/issues/871
    patches =
      old.patches or []
      ++ [
        (prev.fetchpatch {
          url = "https://gitlab.gnome.org/GNOME/pango/-/commit/4403954455f2b4a815b32e11c44f79b2e665e94c.diff";
          hash = "sha256-9HtPsBwqBR56YewDEbik1U1jakC7wTaCkKR+YXb9s4E=";
        })
      ];
  });
})
```
