From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tango-icon-theme: enable strictDeps and structuredAttrs, use SRI hash
Date: Mon, 01 Jun 2026 21:20:40 +0000
Message-ID: <526292.c4596611172@nixpkgs.nixlore.dev>
In-Reply-To: <526292@nixpkgs.nixlore.dev>
References: <526292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526292#issuecomment-4596611172
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right; there is no observable difference at runtime. My initial thought was to ensure the system gets the SVG loader alongside the icons, but you're right that `buildInputs` doesn't achieve that for a data package anyway (it would require `propagatedBuildInputs`).

On second thought, propagating it would be an anti-pattern. An icon theme should be strictly passive data, and the loader is an application-level concern. GTK apps need `librsvg` via `gdk-pixbuf`, but Qt apps use their own SVG rendering stack. Propagating `librsvg` here would unnecessarily bloat non-GTK closures.

The inclusion of the loader is definitely better handled by individual applications (e.g., via `wrapGAppsHook`), desktop environment modules, or standard `systemPackages`. Since `librsvg` is only invoked via `rsvg-convert` at build time, it strictly belongs in `nativeBuildInputs`.

The PR looks good to me!
