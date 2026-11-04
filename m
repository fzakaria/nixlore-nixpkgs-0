From: "kolmodin" <kolmodin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librsvg: fix gdk-pixbuf SVG loader on Darwin (fixes inkscape)
Date: Wed, 04 Nov 2026 22:28:15 +0000
Message-ID: <520909.c6643754099@nixpkgs.nixlore.dev>
In-Reply-To: <520909@nixpkgs.nixlore.dev>
References: <520909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520909#issuecomment-6643754099
X-GitHub-Login: kolmodin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing in favour of #516039 (merged 2026-08-26), which fixes the same problem in a different way. It patches librsvg's meson_install.py on Darwin, so the loader is installed as libpixbufloader-svg.so and links to librsvg-2.2.dylib by its absolute path instead of @rpath.

I tested on aarch64-darwin with current master, without this PR: the SVG loader is correct, loaders.cache has the svg entry, and inkscape starts and draws its icons properly. 

Thanks @hfxbse for the review!
