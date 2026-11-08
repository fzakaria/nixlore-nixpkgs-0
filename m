From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mediatomb: drop obsolete gerbera config entries
Date: Sun, 08 Nov 2026 16:44:31 +0000
Message-ID: <584242.c6724196903@nixpkgs.nixlore.dev>
In-Reply-To: <584242@nixpkgs.nixlore.dev>
References: <584242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584242#issuecomment-6724196903
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> e.g. for playing with transcoding config, I've had to either hack into the module, or manage the whole config file myself: https://github.com/bendlas/nixpkgs/commit/e6bec16a15fc1579d3267abdf2d588881d5c6d71 https://github.com/bendlas/nixpkgs/commit/2c83f16edb57a0a21f8e3d4a54e74de0fb21c4ac

This seems to be the conclusion I ended up with myself, after adding 2 options to the modules (mimetypes + transcoding options for my ISP media player, a freebox revolution). It's a bit sad to lose some of the module capabilities, like mediaDir generation. 

Without going full freeformat, the module could expose a dict of sections with defaults that the user can override.
Note sections can be loaded via `from-file` since 3.2.0 https://docs.gerbera.io/en/latest/config-general.html#section . Well I got to make it work first before overengineering this xD
