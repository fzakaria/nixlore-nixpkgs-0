From: "ricardomaps" <ricardomaps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hevel: init at 0-unstable-2026-05-07, neuswc: init at 0-unstable-2026-10-02, neuwld: init at 0-unstable-2026-08-13, nixos/hevel: init
Date: Fri, 20 Mar 2026 18:15:43 +0000
Message-ID: <501543.c4100091019@nixpkgs.nixlore.dev>
In-Reply-To: <501543@nixpkgs.nixlore.dev>
References: <501543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501543#issuecomment-4100091019
X-GitHub-Login: ricardomaps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does `neuswc` require `libinput`? It seems to build without it.

it doesn't require it, if it doesn't find libinput it just uses evdev, but if it does find libinput it tries to build with it + libudev (at least on linux)

this is the relevant portion of the meson.build:

```
if input_backend == 'auto'
  if os == 'linux'
    input_backend = libinput.found() ? 'libinput' : 'evdev'
  elif os == 'netbsd'
    input_backend = 'wscons'
  else
    error('Failed to determine input backend for ' + os)
  endif
endif  

if input_backend == 'libinput'
  udev = dependency('libudev', required: get_option('udev'))
  if udev.found()
    add_project_arguments('-DENABLE_LIBUDEV', language: 'c')
  endif
  requires_private += [libinput, udev]
elif input_backend == 'evdev'
  add_project_arguments([
    '-DEVDEV_KBD_DEVICE="@0@"'.format(get_option('evdev-keyboard')),
    '-DEVDEV_POINTER_DEVICE="@0@"'.format(get_option('evdev-pointer')),
  ], language: 'c')
endif
```
