From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.kenjutu: init at 0.2.4
Date: Sat, 01 Aug 2026 14:21:14 +0000
Message-ID: <547493.c5151824626@nixpkgs.nixlore.dev>
In-Reply-To: <547493@nixpkgs.nixlore.dev>
References: <547493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547493#issuecomment-5151824626
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mrcjkb: based on your output it seems to be missing `glib-2.0` on Linux, how do I handle that? A conditional add to the nativeBuildInputs of some sort?

Yes, you can try adding

```nix
++ lib.optionals stdenv.hostPlatform.isLinux [ glib ];
```

to the `nativeBuildInputs`.
