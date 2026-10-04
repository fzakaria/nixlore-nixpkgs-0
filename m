From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp3: fix Darwin build
Date: Sun, 04 Oct 2026 14:03:57 +0000
Message-ID: <513484.rc4177987626@nixpkgs.nixlore.dev>
In-Reply-To: <513484.patch.4f6ad581f918@nixpkgs.nixlore.dev>
References: <513484@nixpkgs.nixlore.dev> <513484.patch.4f6ad581f918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513484#discussion_r4177987626
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
> @@ -117,6 +118,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        session_conf = "${dbus.out}/share/dbus-1/session.conf";
>      })
> +
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    # Upstream's macOS packaging job builds and installs a fixed prefix without
> +    # running this test suite; nixpkgs runs these checks from a temporary build tree.
> +    # Keep Script-Fu's testing path compatible with its two-directory lookup.

Could you please add a reference to upstream issue/whatever available:

```suggestion
    # Keep Script-Fu's testing path compatible with its two-directory lookup.
    # Alternative rejected patch: https://gitlab.gnome.org/GNOME/gimp/-/merge_requests/2851
```
