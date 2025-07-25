From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libheif: use absolute binary path in thumbnailer file
Date: Fri, 25 Jul 2025 23:53:54 +0000
Message-ID: <427112.c3120710936@nixpkgs.nixlore.dev>
In-Reply-To: <427112@nixpkgs.nixlore.dev>
References: <427112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427112#issuecomment-3120710936
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am a bit unsure if `libpixbufloader-heif.so` really belongs in `$out` when we have `$lib`. But save for that, LGTM

Thanks for taking a look at this!

Yeah, I think moving the gdk-pixbuf loader to `$lib` is reasonable. Updated the PR accordingly.

There were a few explicit usages of `libheif.out` in the context of `gnome._gdkPixbufCacheBuilder_DO_NOT_USE`, which I had to change to `libheif.lib` because the function operates on gdk-pixbuf loaders. I think this is the right approach, but maybe someone can double-check?
