From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: enable fortify when using clang
Date: Sun, 05 Apr 2026 04:34:07 +0000
Message-ID: <506853.c4188257562@nixpkgs.nixlore.dev>
In-Reply-To: <506853@nixpkgs.nixlore.dev>
References: <506853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506853#issuecomment-4188257562
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't try to dig into GCC's behavior, beyond confirming that it detects a buffer overflow when we reenable fortify (but disable `strictflexarrays1`). I found Vim's odd behavior around the `uf_name[4]` field but I assume there's other similar patterns and that's what GCC is complaining about. Vim's configure script is trying to gate the `-D_FORTIFY_SOURCE=1` stuff on a GCC check but it catches clang with that same check (it's actually a check for support for `__GNUC__`).

I have not tried proposing anything upstream, and I'm not planning on doing so either, but I have no objection to anyone else proposing something.
