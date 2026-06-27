From: "yet-another-npc" <yet-another-npc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacezero: init at 0.86.01
Date: Sat, 27 Jun 2026 21:14:36 +0000
Message-ID: <534278.c4821752255@nixpkgs.nixlore.dev>
In-Reply-To: <534278@nixpkgs.nixlore.dev>
References: <534278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534278#issuecomment-4821752255
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So it just immediately errors

I investigated it and on my system the spacezero relies on GTK2' legacy font load API which relies on X server's core font path. On my system it falls back to <mark> -bitstream-courier </mark> and starts successfully while your log indicates that no fallback could be loaded on your system.

I verified by adding font packages to the package but that did not change runtime behavior since the fonts is resolved through X server's font path rather that nix store. I couldn't find established pattern for application packages that depend on legacy X11 fonts.

Is there any preferred approach for handling required X11 fonts?
