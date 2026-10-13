From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kdePackages: Plasma 6.7.5 -> 6.8
Date: Tue, 13 Oct 2026 16:36:18 +0000
Message-ID: <561955.c6150371756@nixpkgs.nixlore.dev>
In-Reply-To: <561955@nixpkgs.nixlore.dev>
References: <561955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561955#issuecomment-6150371756
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like kdepim-addons fails to build: (master at b5233f919b8e2983cb0e85598a503fceb90db811 + this PR)
```
error: Cannot build '/nix/store/s84aay484llfpmk0jdp520zziybns8ym-ktnef-26.08.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/h98179vjm6wd6pzji7lggnybgajmgsvw-ktnef-26.08.2
         /nix/store/prjlxwhkigipj9gq6n55s5cnkwvjr097-ktnef-26.08.2-debug
         /nix/store/r514mc8vz2xgmnavwdid273ygagxf5ik-ktnef-26.08.2-dev
         /nix/store/y3bvc7129b9jfb8iypq36snm81mziwmb-ktnef-26.08.2-devtools
       Last 25 log lines:
       >
       > -- Skipping execution of outbound license tests.
       > -- Performing Test HAVE_STDATOMIC
       > -- Performing Test HAVE_STDATOMIC - Success
       > -- Found WrapAtomic: TRUE
       > -- Found OpenGL: /nix/store/mj9klbkhzal0vc1aazsajrydkimhc0h2-libglvnd-1.7.0/lib/libOpenGL.so
       > -- Found WrapOpenGL: TRUE
       > -- Found WrapVulkanHeaders: /nix/store/70gg5639vl0vrh52jc4ivb18rab3z5hq-vulkan-headers-1.4.357.0/include
       > CMake Error at CMakeLists.txt:111 (find_package):
       >   Could not find a package configuration file provided by
       >   "KPim6CalendarUtils" (requested version 6.8.2) with any of the following
       >   names:
       >
       >     KPim6CalendarUtils.cps
       >     kpim6calendarutils.cps
       >     KPim6CalendarUtilsConfig.cmake
       >     kpim6calendarutils-config.cmake
       >
       >   Add the installation prefix of "KPim6CalendarUtils" to CMAKE_PREFIX_PATH or
       >   set "KPim6CalendarUtils_DIR" to a directory containing one of the above
       >   files.  If "KPim6CalendarUtils" provides a separate development package or
       >   SDK, be sure it has been installed.
       >
       >
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/s84aay484llfpmk0jdp520zziybns8ym-ktnef-26.08.2.drv
error: Cannot build '/nix/store/c6zl3z68hi02g6lk9rb9igvm7sk1ixh9-kdepim-addons-26.08.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1mn4g0bzcxvsandfa6pa8lihycwqghry-kdepim-addons-26.08.2-devtools
         /nix/store/hhyb57362fzj4gpj89q8z4hf6igybzl0-kdepim-addons-26.08.2-debug
         /nix/store/wl7kraqrfijnjliyqyhvym2km70k6n6x-kdepim-addons-26.08.2
         /nix/store/ynr1hbxbjs2zqk9hc0c6ba9j5a0dl8k2-kdepim-addons-26.08.2-dev
error: Cannot build '/nix/store/f30md1l6gxsyq2iik2nsj72vkk4ymg6y-kmail-26.08.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/7i2mfd7a9p24ddn9raa5n0hqybfk6jmm-kmail-26.08.2
         /nix/store/8c032y4ikrir9ihf1j9h0hmsl5ijl7rg-kmail-26.08.2-devtools
         /nix/store/k0gjpa2knzj6dl5xcdvxda9x8f7953qz-kmail-26.08.2-debug
         /nix/store/ym6816x9q6hb9hpv5gi4cxz4l74kzkdy-kmail-26.08.2-dev
error: Cannot build '/nix/store/yk2vqc18042mrcfrmg6nwg2lbkdcfxpm-system-path.drv'.
       Reason: 1 dependency failed.
```
