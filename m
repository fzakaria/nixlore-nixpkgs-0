From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp3: fix Darwin build
Date: Tue, 15 Sep 2026 03:16:43 +0000
Message-ID: <513484.c5674136675@nixpkgs.nixlore.dev>
In-Reply-To: <513484@nixpkgs.nixlore.dev>
References: <513484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513484#issuecomment-5674136675
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been able to fix the tests, I think this PR is as ready as it can be.

TL;DR Upstream’s macOS CI only builds and installs GIMP, while nixpkgs runs the full test suite from a temporary build tree, exposing missing Script-Fu paths and C-test rpaths.

Details
- macOS CI job (https://gitlab.gnome.org/GNOME/gimp/-/blob/GIMP_3_2_4/.gitlab-ci.yml?ref_type=tags#L708-710)
- macOS build script: `ninja` and `ninja install`, no tests (https://gitlab.gnome.org/GNOME/gimp/-/blob/GIMP_3_2_4/build/macos/2_build-gimp-macports.sh?ref_type=tags#L38-53)
- Debian job running `ninja test` (https://gitlab.gnome.org/GNOME/gimp/-/blob/GIMP_3_2_4/.gitlab-ci.yml?ref_type=tags#L320-332)

Variables:
```text
$src    = /nix/var/nix/builds/.../gimp-3.2.4
$build  = $src/build
$config = $build/.GIMP3-build-config-abc123
```
| Component | Without fixes | With fixes |
|---|---|---|
| GIMP test executable | `$build/app/gimp-console-3.2` | `$build/app/gimp-console-3.2` |
| Script-Fu user entry | Missing | `$config/scripts` (empty but required) |
| Script-Fu system entry | `$src/data/scripts` | `$src/data/scripts` |
| Script-Fu search path | `$src/data/scripts` only | `$config/scripts:$src/data/scripts` |
| C test plug-in | `$build/libgimp/tests/c-tests/<test>/<test>` | Same path |
| C-test library lookup | `@rpath/libgimp-3.0.0.dylib` resolves through incorrect relative paths such as `$build/libgimp/tests/libgimp*/libgimp*-3.0.0.dylib` | `@rpath/libgimp-3.0.0.dylib` additionally resolves through `$build/libgimp*/libgimp*-3.0.0.dylib` |
| `GIMP_TEMP_UPDATE_RPATH` | Contains regular plug-ins and GIMP libraries, but not generated C-test plug-ins | Also contains each generated C-test plug-in |
| Test result | Affected tests time out or fail | All 18/18 checks pass |

See also rejected fix for the Script-Fu issue: [GNOME/gimp#2851](https://gitlab.gnome.org/GNOME/gimp/-/merge_requests/2851)
