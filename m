From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: use yad instead of zenity to reduce closure size
Date: Wed, 11 Feb 2026 15:47:27 +0000
Message-ID: <489428.c3885301405@nixpkgs.nixlore.dev>
In-Reply-To: <489428@nixpkgs.nixlore.dev>
References: <489428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489428#issuecomment-3885301405
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LordGrimmauld well, generally I agree. But I definitely won't low level libraries like sdl3 depends on gtk4, libgtkwebkit, adwaita etc. And we anyway have libdecor as dependency, which use gtk3 anyway (pulling in both same time even worse idea)

I see as an option removing patching in zenity at all, and let use `zenity` from user's $PATH (it probably may break some apps)
Another option -- find (or even write) some minimal zenity replacement using only bare wayland libs. I would like to do it, but probably not now.
