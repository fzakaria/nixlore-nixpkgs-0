From: "ppdms" <ppdms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ld64: fix undefined behavior in fixup iterators
Date: Mon, 20 Jul 2026 21:09:57 +0000
Message-ID: <543790.c5027311807@nixpkgs.nixlore.dev>
In-Reply-To: <543790@nixpkgs.nixlore.dev>
References: <543790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543790#issuecomment-5027311807
X-GitHub-Login: ppdms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a bit frustrating. I actually fixed this issue in my original PR for #307880, but since it was only triggering when ld64 was built with LTO, I dropped the patch in response to feedback. 😓
> 
> (There are also unaligned pointer access in several places, which is UB, but those have been an issue … yet.)
> 
> Does this also fix the issue with enabling `libcxxhardeningfast` (see #536365)? An easy test for that is removing the hardening disable and trying to build Glib. If the issue still exists, the linker should crash during the build.

Yes. I just removed the `libcxxhardeningfast` disable and successfully built Glib (`nix build .#glib --no-link -L`) on aarch64-darwin with this patched ld64. Glib completed all 1611 build steps, including GIO, without the linker crashing. I'm including removal of the hardening disable in this PR. 

Glib build log:
[glib-libcxxhardeningfast.log](https://github.com/user-attachments/files/30204419/glib-libcxxhardeningfast.log)
