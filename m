From: "evysgarden" <evysgarden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdl3-image: 3.2.4 -> 3.2.6
Date: Thu, 01 Jan 2026 13:30:36 +0000
Message-ID: <475844.c3703697074@nixpkgs.nixlore.dev>
In-Reply-To: <475844@nixpkgs.nixlore.dev>
References: <475844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475844#issuecomment-3703697074
X-GitHub-Login: evysgarden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 475844`
Commit: `9807badd2b4d54ddebef71bfea29bb1afe5730fd`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- brutespray
- medusa
- medusa.man

  :white_check_mark: 36 packages built:

- budgie-control-center
- budgie-control-center.debug
- crowbar
- crowbar.dist
- freerdp
- gnome-connections
- gnome-control-center
- gnome-control-center.debug
- gnome-remote-desktop
- gtk-frdp
- guacamole-server
- kdePackages.krdc
- kdePackages.krdc.debug
- kdePackages.krdc.dev
- kdePackages.krdc.devtools
- kdePackages.krdp
- kdePackages.krdp.debug
- kdePackages.krdp.dev
- kdePackages.krdp.devtools
- phosh
- phosh-mobile-settings
- python313Packages.pysdl3
- python313Packages.pysdl3.dist
- python314Packages.pysdl3
- python314Packages.pysdl3.dist
- remmina
- sdl3-image
- sdl3-image.dev
- sdl3-image.lib
- tauon
- tauon.dist
- weston
- winboat
- x11docker
- xwayland-run
- xwayland-run.man

---

Error logs: `x86_64-linux`

medusa
<pre>  442 |   pResponseCallback = response_callback;
      |                     ^
ssh.c:398:6: note: &#x27;response_callback&#x27; declared here
  398 | void response_callback(const char* name, int name_len, const char* instruction, int instruction_len, int num_prompts, const LIBSSH2_USERAUTH_KBDINT_PROMPT* prompts, LIBSSH2_USERAUTH_KBDINT_RESPONSE* responses, void **abstract)
      |      ^~~~~~~~~~~~~~~~~
ssh.c:495:11: error: passing argument 4 of &#x27;libssh2_userauth_keyboard_interactive_ex&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  495 |       if (libssh2_userauth_keyboard_interactive(session, szLogin, pResponseCallback) )
      |           ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |           |
      |           void (*)(void)
/nix/store/dp3sg21kr75b2059s94g3a2vg8dfajmv-libssh2-1.11.1-dev/include/libssh2.h:798:42: note: expected &#x27;void (*)(const char *, int,  const char *, int,  int,  const LIBSSH2_USERAUTH_KBDINT_PROMPT *, LIBSSH2_USERAUTH_KBDINT_RESPONSE *, void **)&#x27; but argument is of type &#x27;void (*)(void)&#x27;
  798 |                                          LIBSSH2_USERAUTH_KBDINT_RESPONSE_FUNC
      |                                          ^
make[3]: *** [Makefile:781: ssh.o] Error 1
make[3]: Leaving directory &#x27;/build/source/src/modsrc&#x27;
make[2]: *** [Makefile:418: all-recursive] Error 1
make[2]: Leaving directory &#x27;/build/source/src&#x27;
make[1]: *** [Makefile:446: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:344: all] Error 2</pre>
