From: "sehHeiden" <sehHeiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softmaker-{office,nx}: 2024.1234 -> 2026.1504
Date: Sun, 01 Nov 2026 21:46:45 +0000
Message-ID: <567623.c6564347620@nixpkgs.nixlore.dev>
In-Reply-To: <567623@nixpkgs.nixlore.dev>
References: <567623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567623#issuecomment-6564347620
X-GitHub-Login: sehHeiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addendum from testing locally: **revision 1238 of the 2024 edition** does not build with the current expression. It adds `libdecor-cairo.so`, `libdecor-gtk.so` and `libdecor-main.so`, and `autoPatchelfHook` reports ten unsatisfied dependencies (libdecor-0, libgtk-3, libgdk-3, libcairo, libpango*, libdbus-1). With those five build inputs added, 2024 revision 1238 builds and starts. 2026 revision 1504 does not ship any of these files.

Note that `textmaker` does not reference any of the three files — they are optional drop-in plugins, and `autoPatchelfHook` picks them up only because it walks every ELF in the output. So this is a build issue for 2024 revision 1238, not a functional one for the applications themselves.

A `softmaker-office-2024` attribute would therefore also need those inputs in `generic.nix` — happy to prepare that if you prefer keeping both lines.
