From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pingus: unstable-0.7.6.0.20191104 -> 0.7.6-unstable-2025-07-21
Date: Sun, 12 Oct 2025 08:41:00 +0000
Message-ID: <451098.r3327972940@nixpkgs.nixlore.dev>
In-Reply-To: <451098@nixpkgs.nixlore.dev>
References: <451098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451098#pullrequestreview-3327972940
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

#### Review per https://github.com/NixOS/nixpkgs/tree/0b4defa2584313f3b781240b29d61f6f9f7e0df3/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines  (**see below**)
- [x] package builds on *x86_64-linux*  (**see below**)
- [x] executables tested on *x86_64-linux*  (**see below**)
- [x] any change of upstream are verified  (**see below**)
- [x] the motives for any special packaging choices are documented
- [ ] all depending packages build
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

##### Possible improvements

*   According to https://github.com/NixOS/nixpkgs/tree/0b4defa2584313f3b781240b29d61f6f9f7e0df3/pkgs#versioning , versions must start with a digit, so those need to be fixed (see also my inline comment at `pingus` package).

*   Non-blocking suggestion:  Please move the commit "pingus: unstable-0.7.6.0.20191104 -> unstable-0.8.0-20250721" to the tip of the branch.  That commit doesn't make sense without the other packages.  `nixpkgs` probably even has problems evaluating with that commit alone, as it references missing packages.  Reordering of commits would make it easier to do bisections in the repo later (even bisections that don't concern pingus or one of the new libraries would profit).

*   With `hash = "sha256-jQYZM7VLqbl9/+QXyswEXdGmwOq/nxRzWARvcDqNM9M=";` in `pingus.src`, I am able to build everything on my machine.  However, starting `$out/bin/pingus` immediatelly fails with an exception that is not further explained:

    ```
    $ rm -rf ~/.config/pingus*
    $ LANG=en_US.UTF-8 result/bin/pingus -D
    [INFO ] /build/source/src/util/system.cpp:257: System::create_dir: %1
    [INFO ] /build/source/src/util/system.cpp:264: Successfully created: /home/pingu/.config/pingus-0.8
    [INFO ] /build/source/src/util/system.cpp:257: System::create_dir: %1
    [INFO ] /build/source/src/util/system.cpp:264: Successfully created: /home/pingu/.config/pingus-0.8/levels
    [INFO ] /build/source/src/util/system.cpp:257: System::create_dir: %1
    [INFO ] /build/source/src/util/system.cpp:264: Successfully created: /home/pingu/.config/pingus-0.8/levels/dist
    [INFO ] /build/source/src/util/system.cpp:257: System::create_dir: %1
    [INFO ] /build/source/src/util/system.cpp:264: Successfully created: /home/pingu/.config/pingus-0.8/themes
    [INFO ] /build/source/src/util/system.cpp:257: System::create_dir: %1
    [INFO ] /build/source/src/util/system.cpp:264: Successfully created: /home/pingu/.config/pingus-0.8/savegames
    [INFO ] /build/source/src/util/system.cpp:257: System::create_dir: %1
    [INFO ] /build/source/src/util/system.cpp:264: Successfully created: /home/pingu/.config/pingus-0.8/images
    [INFO ] /build/source/src/util/system.cpp:257: System::create_dir: %1
    [INFO ] /build/source/src/util/system.cpp:264: Successfully created: /home/pingu/.config/pingus-0.8/cache
    [INFO ] /build/source/src/util/system.cpp:257: System::create_dir: %1
    [INFO ] /build/source/src/util/system.cpp:264: Successfully created: /home/pingu/.config/pingus-0.8/demos
    [INFO ] /build/source/src/util/system.cpp:257: System::create_dir: %1
    [INFO ] /build/source/src/util/system.cpp:264: Successfully created: /home/pingu/.config/pingus-0.8/backup
    [INFO ] /build/source/src/util/system.cpp:257: System::create_dir: %1
    [INFO ] /build/source/src/util/system.cpp:264: Successfully created: /home/pingu/.config/pingus-0.8/screenshots
    [INFO ] /build/source/src/pingus/pingus_main.cpp:103: /home/pingu/.config/pingus-0.8/config: config file not found
    Welcome to Pingus 0.7.6-631-gb0ceeeeb9!
    =======================================
    userdir:                 /home/pingu/.config/pingus-0.8/
    datadir:                 /nix/store/6f61bagndzg5jnvdzahsyjr0d2ypqyra-pingus-unstable-0.8.0-20250721/share/pingus
    language:                English (en)
    sound support:           enabled
    music support:           enabled
    fullscreen:              disabled

    [INFO ] /build/source/src/engine/display/display.cpp:95: sdl isize(1024, 768) window
    [INFO ] /build/source/src/pingus/savegame_manager.cpp:48: /home/pingu/.config/pingus-0.8/savegames/savegames.scm: savegame file not found
    [DEBUG] /build/source/src/util/system.cpp:719: writing /home/pingu/.config/pingus-0.8/savegames/variables.scm
    [DEBUG] /build/source/src/util/system.cpp:719: writing /home/pingu/.config/pingus-0.8/savegames/variables.scm
    Pingus: Standard exception caught!:
    unknown format
    ```

    I tried this on a NixOS 25.05 machine and again inside a VirtualBox with NixOS unstable running, each time within plasma6.

*   I verified all licenses, mostly by looking at what Github project page says.  See my inline comments on where changes are or might be indicated.

    I suggest we add some notes in commit messages about why the license is chosen as it is, so we can reconstruct that if questions arise later.

    Should we open some issues upstream about missing/unclear licenses?

Dear @SchweGELBin , thank you so much for you efforts in rescuing `pingus`!  I really and wholeheartedly appreciate that!

---

Edit: For the record: I performed these tests after rebasing this PR's branch onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/0b4defa2584313f3b781240b29d61f6f9f7e0df3).
