From: "vitorpavani" <vitorpavani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gnome: 49.4 -> 50.0
Date: Tue, 24 Mar 2026 21:13:52 +0000
Message-ID: <501286.c4121401769@nixpkgs.nixlore.dev>
In-Reply-To: <501286@nixpkgs.nixlore.dev>
References: <501286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501286#issuecomment-4121401769
X-GitHub-Login: vitorpavani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick question while testing locally — building the VM with our overlay is taking a very long time (24h+) because overlaying glib and gtk4 causes cache misses for everything that transitively depends on them (WebKit, Qt, ffmpeg, Python packages, etc.) — all ~300+ packages have to compile from source with no binary cache hits.

Is there a smarter way to structure the overlay to avoid this cascade? For example, is it possible to scope the glib/gtk4 bumps only to the GNOME packages that actually need them, rather than replacing them globally? Or is there a known binary cache (like a Hydra jobset) for staging that has these packages pre-built?

Any tips on speeding up local testing of a large GNOME stack bump would be appreciated.
