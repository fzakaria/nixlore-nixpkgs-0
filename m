From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sway: coredump starting around mid Sept 2025
Date: Wed, 15 Oct 2025 18:56:27 +0000
Message-ID: <449198.c3407833231@nixpkgs.nixlore.dev>
In-Reply-To: <449198@nixpkgs.nixlore.dev>
References: <449198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449198#issuecomment-3407833231
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's an overlay, which should take the patch and apply. Not sure if it works, but maybe others could test as well.

```nix
{
  nixpkgs.overlays = [
    (_self: super: {
      wlroots_0_19 = super.wlroots_0_19.overrideAttrs (old: {
        patches = old.patches ++ [
          (super.fetchpatch {
            url = "https://gitlab.freedesktop.org/wlroots/wlroots/-/commit/7392b3313a7b483c61f4fea648ba8f2aa4ce8798.patch";
            sha256 = "sha256-SK463pnIX2qjwRblCJRbvJeZTL6wAXho6wBIJ10OuNk=";
          })
        ];
      });
    })
  ];
}
```
