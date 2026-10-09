From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarf-fortress-packages.dwarf-fortress_0_47_05.dfhack: use cizra fork
Date: Fri, 09 Oct 2026 04:31:22 +0000
Message-ID: <570829.c6074299743@nixpkgs.nixlore.dev>
In-Reply-To: <570829@nixpkgs.nixlore.dev>
References: <570829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570829#issuecomment-6074299743
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm able to build dfhack but the whole lazy pack may need a tweak:
```
these 4 derivations will be built:
  /nix/store/k26ffmp6xwhk5wnrbc4blgqd42hpdd7x-dwarf-therapist-41.2.5.drv
  /nix/store/38x13jczsa9k4mz0z7bd2fvigjshmrqn-dwarf-therapist.in.drv
  /nix/store/a5iffhlmwxg8y07ff36312j10azh97h0-dwarf-therapist-41.2.5.drv
  /nix/store/94ywizrxrchkwsi54pdxl5yld1fl4fls-dwarf-fortress-full-0.47.05.drv
building '/nix/store/k26ffmp6xwhk5wnrbc4blgqd42hpdd7x-dwarf-therapist-41.2.5.drv'...
Running phase: qtPreHook
Running phase: unpackPhase
unpacking source archive /nix/store/bpijsf4zkvk9kk0a36ffsaz0qvan7hns-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/63f9mw5nnpacwa7l49669zsh0chqn1hg-dwarf-therapist-41.2.5/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/63f9mw5nnpacwa7l49669zsh0chqn1hg-dwarf-therapist-41.2.5/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/63f9mw5nnpacwa7l49669zsh0chqn1hg-dwarf-therapist-41.2.5/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/63f9mw5nnpacwa7l49669zsh0chqn1hg-dwarf-therapist-41.2.5/share/doc/DwarfTherapist -DCMAKE_INSTALL_INFODIR=/nix/store/63f9mw5nnpacwa7l49669zsh0chqn1hg-dwarf-therapist-41.2.5/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/63f9mw5nnpacwa7l49669zsh0chqn1hg-dwarf-therapist-41.2.5/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/63f9mw5nnpacwa7l49669zsh0chqn1hg-dwarf-therapist-41.2.5/include -DCMAKE_INSTALL_SBINDIR=/nix/store/63f9mw5nnpacwa7l49669zsh0chqn1hg-dwarf-therapist-41.2.5/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/63f9mw5nnpacwa7l49669zsh0chqn1hg-dwarf-therapist-41.2.5/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/63f9mw5nnpacwa7l49669zsh0chqn1hg-dwarf-therapist-41.2.5/lib -DCMAKE_STRIP=/nix/store/j1938gsbvbhkyz4kbmvjk56r479mkw3s-gcc-wrapper-16.2.0/bin/strip -DCMAKE_RANLIB=/nix/store/j1938gsbvbhkyz4kbmvjk56r479mkw3s-gcc-wrapper-16.2.0/bin/ranlib -DCMAKE_AR=/nix/store/j1938gsbvbhkyz4kbmvjk56r479mkw3s-gcc-wrapper-16.2.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/63f9mw5nnpacwa7l49669zsh0chqn1hg-dwarf-therapist-41.2.5 -GNinja
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 3.5 has been removed from CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
```
I think this is fairly new, do you mind pulling in the above patch too?
