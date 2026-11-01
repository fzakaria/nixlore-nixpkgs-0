From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwarf-fortress-packages: move to by-name
Date: Sun, 01 Nov 2026 10:40:02 +0000
Message-ID: <581704.patch.d21ac02d5110@nixpkgs.nixlore.dev>
In-Reply-To: <581704@nixpkgs.nixlore.dev>
References: <581704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581704/commits/d21ac02d51106f190baee06540769fafd32c7434
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move pkgs/games/dwarf-fortress to pkgs/by-name/dw/dwarf-fortress.
dwarf-fortress now comes from package.nix, which passes override
arguments on to the wrapper, as perfetto-sdk does, so e.g.
dwarf-fortress.override { enableFPS = true; } keeps working.

dwarf-fortress-packages, dwarf-fortress-full, dwarf-therapist and dfhack
stay in all-packages.nix.

No rebuilds: every package in dwarf-fortress-packages, the top-level
attributes and the documented overrides are unchanged.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/dw/dwarf-fortress/README.md      |   9 +
 pkgs/by-name/dw/dwarf-fortress/default.nix    | 166 +++++
 pkgs/by-name/dw/dwarf-fortress/df.lock.json   | 148 ++++
 .../dw/dwarf-fortress/df_permission/2010      |  40 ++
 .../dw/dwarf-fortress/df_permission/2024      |  57 ++
 .../dw/dwarf-fortress/dfhack/default.nix      | 280 ++++++++
 .../dfhack/use-df-linux-dir.patch             |  25 +
 .../dwarf-therapist/default.nix               |  71 ++
 .../dwarf-therapist/dwarf-therapist.in        |  25 +
 .../dwarf-therapist/wrapper.nix               | 136 ++++
 pkgs/by-name/dw/dwarf-fortress/game.nix       | 201 ++++++
 pkgs/by-name/dw/dwarf-fortress/lazy-pack.nix  |  82 +++
 .../legends-browser/default.nix               |  46 ++
 pkgs/by-name/dw/dwarf-fortress/package.nix    |   8 +
 pkgs/by-name/dw/dwarf-fortress/soundsense.nix |  49 ++
 .../dw/dwarf-fortress/themes/default.nix      |  32 +
 .../dw/dwarf-fortress/themes/themes.json      |  87 +++
 .../dw/dwarf-fortress/themes/update.sh        |   8 +
 .../dw/dwarf-fortress/twbt/default.nix        |  83 +++
 pkgs/by-name/dw/dwarf-fortress/unfuck.nix     | 140 ++++
 pkgs/by-name/dw/dwarf-fortress/update.rb      | 655 ++++++++++++++++++
 .../dw/dwarf-fortress/wrapper/default.nix     | 305 ++++++++
 .../wrapper/dwarf-fortress-init.in            | 192 +++++
 .../dwarf-fortress/wrapper/dwarf-fortress.in  |  67 ++
 .../dw/dwarf-fortress/wrapper/soundSense.in   |  11 +
 pkgs/games/dwarf-fortress/README.md           |   9 -
 pkgs/games/dwarf-fortress/default.nix         | 166 -----
 pkgs/games/dwarf-fortress/df.lock.json        | 148 ----
 pkgs/games/dwarf-fortress/df_permission/2010  |  40 --
 pkgs/games/dwarf-fortress/df_permission/2024  |  57 --
 pkgs/games/dwarf-fortress/dfhack/default.nix  | 280 --------
 .../dfhack/use-df-linux-dir.patch             |  25 -
 .../dwarf-therapist/default.nix               |  71 --
 .../dwarf-therapist/dwarf-therapist.in        |  25 -
 .../dwarf-therapist/wrapper.nix               | 136 ----
 pkgs/games/dwarf-fortress/game.nix            | 201 ------
 pkgs/games/dwarf-fortress/lazy-pack.nix       |  82 ---
 .../legends-browser/default.nix               |  46 --
 pkgs/games/dwarf-fortress/soundsense.nix      |  49 --
 pkgs/games/dwarf-fortress/themes/default.nix  |  32 -
 pkgs/games/dwarf-fortress/themes/themes.json  |  87 ---
 pkgs/games/dwarf-fortress/themes/update.sh    |   8 -
 pkgs/games/dwarf-fortress/twbt/default.nix    |  83 ---
 pkgs/games/dwarf-fortress/unfuck.nix          | 140 ----
 pkgs/games/dwarf-fortress/update.rb           | 655 ------------------
 pkgs/games/dwarf-fortress/wrapper/default.nix | 305 --------
 .../wrapper/dwarf-fortress-init.in            | 192 -----
 .../dwarf-fortress/wrapper/dwarf-fortress.in  |  67 --
 .../dwarf-fortress/wrapper/soundSense.in      |  11 -
 pkgs/top-level/all-packages.nix               |   4 +-
 50 files changed, 2925 insertions(+), 2917 deletions(-)
 create mode 100644 pkgs/by-name/dw/dwarf-fortress/README.md
 create mode 100644 pkgs/by-name/dw/dwarf-fortress/default.nix
 create mode 100644 pkgs/by-name/dw/dwarf-fortress/df.lock.json
 create mode 100644 pkgs/by-name/dw/dwarf-fortress/df_permission/2010
 create mode 100644 pkgs/by-name/dw/dwarf-fortress/df_permission/2024
 create mode 100644 pkgs/by-name/dw/dwarf-fortress/dfhack/default.nix
 create mode 100644 pkgs/by-name/dw/dwarf-fortress/dfhack/use-df-linux-dir.patch
 create mode 100644 pkgs/by-name/dw/dwarf-fortress/dwarf-therapist/default.nix
 create mode 100644 pkgs/by-name/dw/dwarf-fortress/dwarf-therapist/dwarf-therapist.in
 create mode 100644 pkgs/by-name/dw/dwarf-fortress/dwarf-therapist/wrapper.nix
 create mode 100644 pkgs/by-name/dw/dwarf-fortress/game.nix
 create mode 100644 pkgs/by-name/dw/dwarf-fortress/lazy-pack.nix
 create mode 100644 pkgs/by-name/dw/dwarf-fortress/legends-browser/default.nix
 create mode 100644 pkgs/by-name/dw/dwarf-fortress/package.nix
 create mode 100644 pkgs/by-name/dw/dwarf-fortress/soundsense.nix
 create mode 100644 pkgs/by-name/dw/dwarf-fortress/themes/default.nix
 create mode 100644 pkgs/by-name/dw/dwarf-fortress/themes/themes.json
 create mode 100755 pkgs/by-name/dw/dwarf-fortress/themes/update.sh
 create mode 100644 pkgs/by-name/dw/dwarf-fortress/twbt/default.nix
 create mode 100644 pkgs/by-name/dw/dwarf-fortress/unfuck.nix
 create mode 100755 pkgs/by-name/dw/dwarf-fortress/update.rb
 create mode 100644 pkgs/by-name/dw/dwarf-fortress/wrapper/default.nix
 create mode 100644 pkgs/by-name/dw/dwarf-fortress/wrapper/dwarf-fortress-init.in
 create mode 100644 pkgs/by-name/dw/dwarf-fortress/wrapper/dwarf-fortress.in
 create mode 100644 pkgs/by-name/dw/dwarf-fortress/wrapper/soundSense.in
 delete mode 100644 pkgs/games/dwarf-fortress/README.md
 delete mode 100644 pkgs/games/dwarf-fortress/default.nix
 delete mode 100644 pkgs/games/dwarf-fortress/df.lock.json
 delete mode 100644 pkgs/games/dwarf-fortress/df_permission/2010
 delete mode 100644 pkgs/games/dwarf-fortress/df_permission/2024
 delete mode 100644 pkgs/games/dwarf-fortress/dfhack/default.nix
 delete mode 100644 pkgs/games/dwarf-fortress/dfhack/use-df-linux-dir.patch
 delete mode 100644 pkgs/games/dwarf-fortress/dwarf-therapist/default.nix
 delete mode 100644 pkgs/games/dwarf-fortress/dwarf-therapist/dwarf-therapist.in
 delete mode 100644 pkgs/games/dwarf-fortress/dwarf-therapist/wrapper.nix
 delete mode 100644 pkgs/games/dwarf-fortress/game.nix
 delete mode 100644 pkgs/games/dwarf-fortress/lazy-pack.nix
 delete mode 100644 pkgs/games/dwarf-fortress/legends-browser/default.nix
 delete mode 100644 pkgs/games/dwarf-fortress/soundsense.nix
 delete mode 100644 pkgs/games/dwarf-fortress/themes/default.nix
 delete mode 100644 pkgs/games/dwarf-fortress/themes/themes.json
 delete mode 100755 pkgs/games/dwarf-fortress/themes/update.sh
 delete mode 100644 pkgs/games/dwarf-fortress/twbt/default.nix
 delete mode 100644 pkgs/games/dwarf-fortress/unfuck.nix
 delete mode 100755 pkgs/games/dwarf-fortress/update.rb
 delete mode 100644 pkgs/games/dwarf-fortress/wrapper/default.nix
 delete mode 100644 pkgs/games/dwarf-fortress/wrapper/dwarf-fortress-init.in
 delete mode 100644 pkgs/games/dwarf-fortress/wrapper/dwarf-fortress.in
 delete mode 100644 pkgs/games/dwarf-fortress/wrapper/soundSense.in

diff --git a/pkgs/by-name/dw/dwarf-fortress/README.md b/pkgs/by-name/dw/dwarf-fortress/README.md
new file mode 100644
index 000000000000..210e1f0d0e88
--- /dev/null
+++ b/pkgs/by-name/dw/dwarf-fortress/README.md
@@ -0,0 +1,9 @@
+# dwarf-fortress
+
+Maintainers, please read me!
+
+The policy for updates is currently keeping one major version of DF around since 0.44.
+See [Save Compatibility](https://dwarffortresswiki.org/index.php/Save_compatibility)
+on the DF wiki. Note that saves are backwards compatible, but not forwards-compatible.
+
+This policy has been in effect since Nixpkgs 25.05.
diff --git a/pkgs/by-name/dw/dwarf-fortress/default.nix b/pkgs/by-name/dw/dwarf-fortress/default.nix
new file mode 100644
index 000000000000..bb7a51df5710
--- /dev/null
+++ b/pkgs/by-name/dw/dwarf-fortress/default.nix
@@ -0,0 +1,166 @@
+{
+  stdenv,
+  stdenvNoCC,
+  gcc15Stdenv,
+  lib,
+  libsForQt5,
+  newScope,
+  perlPackages,
+}:
+
+# To whomever it may concern:
+#
+# This directory menaces with spikes of Nix code. It is terrifying.
+#
+# If this is your first time here, you should probably install the dwarf-fortress-full package,
+# for instance with:
+#
+# environment.systemPackages = [ pkgs.dwarf-fortress-packages.dwarf-fortress-full ];
+#
+# You can adjust its settings by using override, or compile your own package by
+# using the other packages here.
+#
+# For example, you can enable the FPS indicator, disable the intro, pick a
+# theme other than phoebus (the default for dwarf-fortress-full), _and_ use
+# an older version with something like:
+#
+# environment.systemPackages = [
+#   (pkgs.dwarf-fortress-packages.dwarf-fortress-full.override {
+#      dfVersion = "0.44.11";
+#      theme = "cla";
+#      enableIntro = false;
+#      enableFPS = true;
+#   })
+# ]
+#
+# Take a look at lazy-pack.nix to see all the other options.
+#
+# You will find the configuration files in ~/.local/share/df_linux/data/init. If
+# you un-symlink them and edit, then the scripts will avoid overwriting your
+# changes on later launches, but consider extending the wrapper with your
+# desired options instead.
+
+let
+  inherit (lib)
+    attrNames
+    getAttr
+    importJSON
+    listToAttrs
+    optionalAttrs
+    recurseIntoAttrs
+    replaceStrings
+    versionAtLeast
+    ;
+
+  callPackage = newScope self;
+
+  # The latest Dwarf Fortress version. Maintainers: when a new version comes
+  # out, ensure that (unfuck|dfhack|twbt) are all up to date before changing
+  # this. Note that unfuck and twbt are not required for 50.
+  latestVersion =
+    self.dfVersions.game.latest.${
+      if stdenv.hostPlatform.isLinux then
+        "linux"
+      else if stdenv.hostPlatform.isDarwin then
+        "darwin"
+      else
+        throw "Unsupported system"
+    };
+
+  # Converts a version to a package name.
+  versionToName = version: "dwarf-fortress_${replaceStrings [ "." ] [ "_" ] version}";
+
+  # A map of names to each Dwarf Fortress package we know about.
+  df-games = listToAttrs (
+    map (dfVersion: {
+      name = versionToName dfVersion;
+      value =
+        let
+          isAtLeast50 = versionAtLeast dfVersion "50.0";
+
+          dwarf-fortress-unfuck = optionalAttrs (!isAtLeast50 && stdenv.hostPlatform.isLinux) (
+            callPackage ./unfuck.nix { inherit dfVersion; }
+          );
+
+          dwarf-fortress = callPackage ./game.nix {
+            inherit dfVersion;
+            inherit dwarf-fortress-unfuck;
+          };
+
+          twbt = optionalAttrs (!isAtLeast50) (callPackage ./twbt { inherit dfVersion; });
+
+          dfhack = callPackage ./dfhack {
+            inherit (perlPackages) XMLLibXML XMLLibXSLT;
+            inherit dfVersion;
+            stdenv = gcc15Stdenv;
+          };
+
+          mkDfWrapper =
+            {
+              dwarf-fortress,
+              dfhack,
+              dwarf-therapist ? null,
+              ...
+            }@args:
+            callPackage ./wrapper (
+              {
+                inherit (self) themes;
+                inherit
+                  dwarf-fortress
+                  twbt
+                  dfhack
+                  dwarf-therapist
+                  ;
+              }
+              // args
+            );
+
+          dwarf-therapist = libsForQt5.callPackage ./dwarf-therapist/wrapper.nix {
+            inherit dwarf-fortress dfhack mkDfWrapper;
+            dwarf-therapist =
+              (libsForQt5.callPackage ./dwarf-therapist {
+                inherit (self) dfVersions;
+              }).override
+                (
+                  optionalAttrs (!isAtLeast50) {
+                    # 41.2.5 is the last version to support Dwarf Fortress 0.47.
+                    version = "41.2.5";
+                    maxDfVersion = "0.47.05";
+                    hash = "sha256-xfYBtnO1n6OcliVt07GsQ9alDJIfWdVhtuyWwuvXSZs=";
+                  }
+                );
+          };
+        in
+        mkDfWrapper { inherit dwarf-fortress dfhack dwarf-therapist; };
+    }) (attrNames self.dfVersions.game.versions)
+  );
+
+  self = rec {
+    dfVersions = importJSON ./df.lock.json;
+
+    # Aliases for the latest Dwarf Fortress and the selected Therapist install
+    dwarf-fortress = getAttr (versionToName latestVersion) df-games;
+    dwarf-therapist = dwarf-fortress.dwarf-therapist;
+    dwarf-fortress-original = dwarf-fortress.dwarf-fortress;
+
+    dwarf-fortress-full = callPackage ./lazy-pack.nix {
+      inherit df-games versionToName latestVersion;
+    };
+
+    soundSense = callPackage ./soundsense.nix { };
+
+    legends-browser = callPackage ./legends-browser { };
+
+    themes = recurseIntoAttrs (
+      callPackage ./themes {
+        stdenv = stdenvNoCC;
+      }
+    );
+
+    # Theme aliases
+    phoebus-theme = themes.phoebus;
+    cla-theme = themes.cla;
+  };
+
+in
+self // df-games
diff --git a/pkgs/by-name/dw/dwarf-fortress/df.lock.json b/pkgs/by-name/dw/dwarf-fortress/df.lock.json
new file mode 100644
index 000000000000..af9b1a77aad7
--- /dev/null
+++ b/pkgs/by-name/dw/dwarf-fortress/df.lock.json
@@ -0,0 +1,148 @@
+{
+  "game": {
+    "latest": {
+      "linux": "53.16",
+      "darwin": "0.47.05"
+    },
+    "versions": {
+      "53.16": {
+        "df": {
+          "version": "53.16",
+          "urls": {
+            "linux": {
+              "url": "https://www.bay12games.com/dwarves/df_53_16_linux.tar.bz2",
+              "outputHash": "sha256-L5wBNLJGXMy3BbjT4yLN/wffc3T/v6//6PmC8u9+fn0="
+            }
+          }
+        },
+        "hack": {
+          "version": "53.16-r1.1",
+          "git": {
+            "url": "https://github.com/DFHack/dfhack.git",
+            "revision": "53.16-r1.1",
+            "outputHash": "sha256-ex6//9ylounbyHVpgyDWLLCCibvu59NOXmpComn4cGg="
+          },
+          "xmlRev": "1dd01aad64219afa0578f1328cf15bd0c6006d5a"
+        }
+      },
+      "52.05": {
+        "df": {
+          "version": "52.05",
+          "urls": {
+            "linux": {
+              "url": "https://www.bay12games.com/dwarves/df_52_05_linux.tar.bz2",
+              "outputHash": "sha256-LPbkt9s/Lx/0tvN5bac6d0r7+nr4P+u3xmDNo+EXHkw="
+            }
+          }
+        },
+        "hack": {
+          "version": "52.05-r2",
+          "git": {
+            "url": "https://github.com/DFHack/dfhack.git",
+            "revision": "52.05-r2",
+            "outputHash": "sha256-wv/4sRAIkb90uStGJ6eMdd/cAMVX5Uqtoe0BR+CDy7s="
+          },
+          "xmlRev": "df0ec27701a2aeaa1ccfb81323f4be55b78e1c10"
+        }
+      },
+      "51.13": {
+        "df": {
+          "version": "51.13",
+          "urls": {
+            "linux": {
+              "url": "https://www.bay12games.com/dwarves/df_51_13_linux.tar.bz2",
+              "outputHash": "sha256-Fdb3QS+P0xL4/U0z6nZyMh78KVHDiu9TI3fF6saAw3I="
+            }
+          }
+        },
+        "hack": {
+          "version": "51.13-r1",
+          "git": {
+            "url": "https://github.com/DFHack/dfhack.git",
+            "revision": "51.13-r1",
+            "outputHash": "sha256-Z6ZmXl4BmSg9jRwPpYKMIw3fW6DYxBJEv8oboh+PbZQ="
+          },
+          "xmlRev": "ae7424d3f40bf60b3906b5b9b472cb9a7209a3a8"
+        }
+      },
+      "50.15": {
+        "df": {
+          "version": "50.15",
+          "urls": {
+            "linux": {
+              "url": "https://www.bay12games.com/dwarves/df_50_15_linux.tar.bz2",
+              "outputHash": "sha256-KkKcXfXjD7dUjQDfKtXiaKfoieRN8wJSYxyN6liBwU4="
+            }
+          }
+        },
+        "hack": {
+          "version": "50.15-r2",
+          "git": {
+            "url": "https://github.com/DFHack/dfhack.git",
+            "revision": "50.15-r2",
+            "outputHash": "sha256-6T1RXdBJdo/tvHXwYATS8emLIfDg7/0cGL4i982iHdY="
+          },
+          "xmlRev": "c6c8f15afec05d457813c003a869509901993af4"
+        }
+      },
+      "0.47.05": {
+        "df": {
+          "version": "0.47.05",
+          "urls": {
+            "linux": {
+              "url": "https://www.bay12games.com/dwarves/df_47_05_linux.tar.bz2",
+              "outputHash": "sha256-rHSm27fX2WIfQwQFCAMiq1DDX2YyNS/y6pI/bcWv/KM="
+            },
+            "darwin": {
+              "url": "https://www.bay12games.com/dwarves/df_47_05_osx.tar.bz2",
+              "outputHash": "sha256-vHmpKtuWSX1ZVGN46MmrLvZ8oiq/vZdjYW3pwuAOXyQ="
+            }
+          }
+        },
+        "hack": {
+          "version": "0.47.05-r9",
+          "git": {
+            "url": "https://github.com/cizra/dfhack.git",
+            "revision": "d61235c5ad8f9de506c9f68f54680b1bbd3b7a96",
+            "outputHash": "sha256-StyOYmBw1EenxyuiPvn+eU/o3YHAvguVXaScU4Fh75M=",
+            "refType": "rev"
+          },
+          "xmlRev": "172b218857ef6b02cb9106d72052392f521bcc8f"
+        }
+      },
+      "0.44.12": {
+        "df": {
+          "version": "0.44.12",
+          "urls": {
+            "linux": {
+              "url": "https://www.bay12games.com/dwarves/df_44_12_linux.tar.bz2",
+              "outputHash": "sha256-Wi0Vcw0htBpo2gnOPDtww+Km/RW5XGy/toV47S0tuXk="
+            },
+            "darwin": {
+              "url": "https://www.bay12games.com/dwarves/df_44_12_osx.tar.bz2",
+              "outputHash": "sha256-IY1TGZ9+ufWMA146XUTYgvG2ngfvY/mKZZDWGm/IptU="
+            }
+          }
+        },
+        "hack": {
+          "version": "0.44.12-r3",
+          "git": {
+            "url": "https://github.com/DFHack/dfhack.git",
+            "revision": "0.44.12-r3",
+            "outputHash": "sha256-8ChD4P7SpSNlhhOsrbIxoJ/T/CWobwvOY7QswxP0KK0="
+          },
+          "xmlRev": "4053321b202a29f667d64d824ba8339ec1b1df4f"
+        }
+      }
+    }
+  },
+  "therapist": {
+    "version": "42.1.21",
+    "maxDfVersion": "53.02",
+    "git": {
+      "url": "https://github.com/Dwarf-Therapist/Dwarf-Therapist.git",
+      "revision": "v42.1.21",
+      "outputHash": "sha256-chdMle+HEKwALuef36RjKbijYk+zXcNBWQNsaZXs2us="
+    }
+  }
+}
diff --git a/pkgs/by-name/dw/dwarf-fortress/df_permission/2010 b/pkgs/by-name/dw/dwarf-fortress/df_permission/2010
new file mode 100644
index 000000000000..dc1c0c151e0b
--- /dev/null
+++ b/pkgs/by-name/dw/dwarf-fortress/df_permission/2010
@@ -0,0 +1,40 @@
+From tarn.adams@gmail.com Sat Oct 30 00:56:16 2010
+Date: Fri, 29 Oct 2010 16:56:15 -0800
+From: Tarn Adams <tarn.adams@gmail.com>
+To: roconnor@theorem.ca
+Subject: Re: Dwarf Fortress Redistribution for NixOS
+
+Sure, that redistribution is fine.  I think I've handled the movie
+issue for next time now.  Thanks for the heads up on that.
+
+Tarn
+
+On Fri, Oct 29, 2010 at 6:56 AM,  <roconnor@theorem.ca> wrote:
+> I'd like to distribute a *slightly* modified version of Dwarf Fortress which
+> is needed to run it under the NixOS distribution of Linux (see
+> <https://nixos.org/>
+>
+> Modification: The interpreter location /lib/ld-linux.so.2 in
+> lib/Dwarf_Fortress is replaced with the location of ld-linux.so.2 under the
+> NixOS distribution (which is currently
+> /nix/store/l8x3fdy1r6zf441vnqa87lzsvxrjbdz9-glibc-2.11.1/lib/ld-linux.so.2
+> but might change at a later date to something similar).
+>
+> I don't need you to recompile Dwarf Fortress.  I can patch the binary itself
+> using patchelf.  I just would like your permission to redistrubute this
+> modified binary.
+>
+> Thanks, I'm looking forward to trying out your game and letting other Nix
+> users try it out too.
+>
+> P.S. the inital_movies are open in read/write mode instead of read-only mode
+> which causes some issues under NixOS because the inital_movies are stored
+> read-only.  I have a workaround, but you may want to consider opening these
+> files in read-only mode.
+>
+> --
+> Russell O'Connor                                      <http://r6.ca/>
+> ``All talk about `theft,''' the general counsel of the American Graphophone
+> Company wrote, ``is the merest claptrap, for there exists no property in
+> ideas musical, literary or artistic, except as defined by statute.''
+>
diff --git a/pkgs/by-name/dw/dwarf-fortress/df_permission/2024 b/pkgs/by-name/dw/dwarf-fortress/df_permission/2024
new file mode 100644
index 000000000000..cdea6958fabd
--- /dev/null
+++ b/pkgs/by-name/dw/dwarf-fortress/df_permission/2024
@@ -0,0 +1,57 @@
+From: Tarn Adams <tarn.adams@gmail.com>
+Date: Thu, 4 Apr 2024 20:18:35 -0700
+Subject: Re: Dwarf Fortress v50 Redistribution for NixOS
+To: Morgan <me@numin.it>
+
+Yeah, it's fine to continue redistributing the classic version as before.
+
+Ah, yeah, I'm aware of the command line issue.  Hopefully it can be cleaned
+up with some of the other missing functionality like legends mode image
+export.
+
+Tarn
+
+On Wed, Apr 3, 2024 at 1:26 AM Morgan <me@numin.it> wrote:
+
+> Tarn,
+>
+> I maintain the Dwarf Fortress package for NixOS (<https://nixos.org>),
+> and wanted to double check with you that packaging v50.x and later is
+> still okay. One of our maintainers previously received permission, but
+> that was 14(!) years ago:
+>
+>
+> https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/dwarf-fortress/df_permission
+>
+> Users installing Dwarf Fortress using Nix automatically pull the
+> tar.bz2 classic builds from the Bay 12 Games site. The Nix package
+> recipes make minor changes to some of the executable files; namely,
+> patching paths to shared object files like SDL, ld-linux.so, and
+> libc++ using patchelf. Users who install Nix or run NixOS can run this
+> whole process automatically and have a working Dwarf Fortress with:
+>
+> `nix run nixpkgs#dwarf-fortress`
+>
+> We don't and can't distribute any of the files from Steam, though
+> users who buy the game can link the Steam game data directory into
+> their Nix Dwarf Fortress data directory and use the tile packs from
+> the Steam version, if they like.
+>
+> ~
+>
+> Enough of that formality: thanks for the game, it's a blast and a joy
+> for the imagination. I use it to make maps for large scale (50+
+> people) D&D campaigns in Southern California.
+>
+> BTW, automatic world generation mode using the command line seems to
+> be broken in v50.12. It navigates to the worldgen menu but doesn't get
+> farther. I'm hoping I can release some Nix scripts that people can use
+> to export world images and such in batch mode at some point, so I
+> don't have to even mess with extracting the game files to get
+> interesting map exports.
+>
+> Thanks,
+> Morgan Jones
+> ----
+> < We are failing in translating hyperreal concepts >  -The Board
+>
diff --git a/pkgs/by-name/dw/dwarf-fortress/dfhack/default.nix b/pkgs/by-name/dw/dwarf-fortress/dfhack/default.nix
new file mode 100644
index 000000000000..108f3bbe908f
--- /dev/null
+++ b/pkgs/by-name/dw/dwarf-fortress/dfhack/default.nix
@@ -0,0 +1,280 @@
+{
+  stdenv,
+  lib,
+  fetchgit,
+  fetchpatch,
+  cmake,
+  fmt,
+  ninja,
+  writeScriptBin,
+  writeText,
+  perl,
+  XMLLibXML,
+  XMLLibXSLT,
+  makeWrapper,
+  zlib,
+  enableStoneSense ? true,
+  allegro5,
+  libGLU,
+  libGL,
+  SDL,
+  SDL2,
+  coreutils,
+  util-linux,
+  ncurses,
+  strace,
+  binutils,
+  gnused,
+  dfVersion,
+  dfVersions,
+}:
+
+let
+  inherit (lib)
+    getAttr
+    hasAttr
+    isAttrs
+    licenses
+    maintainers
+    optional
+    optionals
+    optionalString
+    versionOlder
+    versionAtLeast
+    ;
+
+  release =
+    if isAttrs dfVersion then
+      dfVersion
+    else if hasAttr dfVersion dfVersions.game.versions then
+      (getAttr dfVersion dfVersions.game.versions).hack
+    else
+      throw "[DFHack] Unsupported Dwarf Fortress version: ${dfVersion}";
+
+  inherit (release) version;
+  isAtLeast50 = versionAtLeast version "50.0";
+  needs50Patches = isAtLeast50 && (release.needsPatches or false);
+
+  # revision of library/xml submodule
+  inherit (release) xmlRev;
+
+  arch =
+    if stdenv.hostPlatform.system == "x86_64-linux" then
+      "64"
+    else if stdenv.hostPlatform.system == "i686-linux" then
+      "32"
+    else
+      throw "Unsupported architecture";
+
+  fakegit = writeScriptBin "git" ''
+    #! ${stdenv.shell}
+    if [ "$*" = "describe --tags --long" ]; then
+      echo "${version}-unknown"
+    elif [ "$*" = "describe --tags --abbrev=8 --long" ]; then
+      echo "${version}-unknown"
+    elif [ "$*" = "describe --tags --abbrev=8 --exact-match" ]; then
+      echo "${version}"
+    elif [ "$*" = "rev-parse HEAD" ]; then
+      if [ "$(dirname "$(pwd)")" = "xml" ]; then
+        echo "${xmlRev}"
+      else
+        echo "refs/tags/${version}"
+      fi
+    elif [ "$*" = "rev-parse HEAD:library/xml" ]; then
+      echo "${xmlRev}"
+    else
+      echo "Unhandled git command: '$*'" >&2
+      exit 1
+    fi
+  '';
+
+  needFetchOverrides = versionAtLeast version "53.07-r1";
+
+  fetchOverrides = writeText "fetch-overrides.cmake" ''
+    include_guard(GLOBAL)
+    function(cmake_language_dependency_provider method package_name)
+      if(package_name STREQUAL "fmt")
+        find_package(fmt CONFIG QUIET)
+        if(fmt_FOUND)
+          set(''${package_name}_PROVIDER_SATISFIED TRUE PARENT_SCOPE)
+          return()
+        endif()
+      endif()
+    endfunction()
+  '';
+in
+stdenv.mkDerivation {
+  pname = "dfhack";
+  inherit version;
+
+  # Beware of submodules
+  src = fetchgit (
+    {
+      inherit (release.git) url;
+      hash = release.git.outputHash;
+      fetchSubmodules = true;
+    }
+    // (
+      if (release.git.refType or "tag") == "rev" then
+        { rev = release.git.revision; }
+      else
+        { tag = release.git.revision; }
+    )
+  );
+
+  patches =
+    optional (versionOlder version "0.44.12-r3") (fetchpatch {
+      name = "fix-stonesense.patch";
+      url = "https://github.com/DFHack/stonesense/commit/f5be6fe5fb192f01ae4551ed9217e97fd7f6a0ae.patch";
+      extraPrefix = "plugins/stonesense/";
+      stripLen = 1;
+      hash = "sha256-wje6Mkct29eyMOcJnbdefwBOLJko/s4JcJe52ojuW+8=";
+    })
+    ++ optional (versionOlder version "0.47.04-r1") (fetchpatch {
+      name = "fix-protobuf.patch";
+      url = "https://github.com/DFHack/dfhack/commit/7bdf958518d2892ee89a7173224a069c4a2190d8.patch";
+      hash = "sha256-p+mKhmYbnhWKNiGPMjbYO505Gcg634n0nudqH0NX3KY=";
+    })
+    ++ optional needs50Patches (fetchpatch {
+      name = "use-system-sdl2.patch";
+      url = "https://github.com/DFHack/dfhack/commit/734fb730d72e53ebe67f4a041a24dd7c50307ee3.patch";
+      hash = "sha256-uLX0gdVSzKEVibyUc1UxcQzdYkRm6D8DF+1eSOxM+qU=";
+    })
+    ++ optional needs50Patches (fetchpatch {
+      name = "rename-lerp.patch";
+      url = "https://github.com/DFHack/dfhack/commit/389dcf5cfcdb8bfb8deeb05fa5756c9f4f5709d1.patch";
+      hash = "sha256-QuDtGURhP+nM+x+8GIKO5LrMcmBkl9JSHHIeqzqGIPQ=";
+    })
+    # Newer versions use SDL_GetBasePath and SDL_GetPrefPath with a Windows-esque directory
+    # that mismatches where we have historically stored data in nixpkgs:
+    # https://github.com/libsdl-org/SDL/blob/release-2.24.x/src/filesystem/unix/SDL_sysfilesystem.c#L136
+    # Use SDL_GetPrefPath since this takes XDG_DATA_HOME into account (which is correct).
+    ++ optional (versionAtLeast version "52.02-r2") ./use-df-linux-dir.patch;
+
+  env = {
+    # gcc 11 fix
+    CXXFLAGS = optionalString (versionOlder version "0.47.05-r3") "-fpermissive";
+
+    NIX_CFLAGS_COMPILE = toString (
+      [
+        "-Wno-error=deprecated-enum-enum-conversion"
+      ]
+      ++ optionals (versionOlder version "0.47") [
+        "-fpermissive"
+      ]
+    );
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    perl
+    XMLLibXML
+    XMLLibXSLT
+    makeWrapper
+    fakegit
+  ];
+
+  # We don't use system libraries because dfhack needs old C++ ABI.
+  buildInputs = [
+    zlib
+  ]
+  ++ optional isAtLeast50 SDL2
+  ++ optional (!isAtLeast50) SDL
+  ++ optionals enableStoneSense [
+    allegro5
+    libGLU
+    libGL
+  ]
+  ++ optionals needFetchOverrides [
+    fmt
+  ];
+
+  preConfigure = ''
+    # Trick the build system into believing we have .git.
+    mkdir -p .git/modules/library/xml
+    touch .git/index .git/modules/library/xml/index
+  '';
+
+  cmakeFlags = [
+    # Race condition in `Generating codegen.out.xml and df/headers` that is fixed when using Ninja.
+    "-GNinja"
+    "-DDFHACK_BUILD_ARCH=${arch}"
+
+    # Don't download anything.
+    "-DDOWNLOAD_RUBY=OFF"
+    "-DUSE_SYSTEM_SDL2=ON"
+
+    # Ruby support with dfhack is very spotty and was removed in version 50.
+    "-DBUILD_RUBY=OFF"
+  ]
+  ++ optionals enableStoneSense [
+    "-DBUILD_STONESENSE=ON"
+    "-DSTONESENSE_INTERNAL_SO=OFF"
+  ]
+  ++ optionals needFetchOverrides [
+    "-DFETCHCONTENT_FULLY_DISCONNECTED=ON"
+    "-DCMAKE_PROJECT_TOP_LEVEL_INCLUDES=${fetchOverrides}"
+  ];
+
+  preFixup = ''
+    # Wrap dfhack scripts.
+    if [ -f $out/dfhack ]; then
+      wrapProgram $out/dfhack \
+        --inherit-argv0 \
+        --set-default SteamAppId 0 \
+        --set-default DFHACK_NO_RENAME_LIBSTDCXX 1 \
+        --suffix PATH : ${
+          lib.makeBinPath [
+            coreutils
+            util-linux
+            strace
+            gnused
+            binutils
+            ncurses
+          ]
+        }
+    fi
+
+    if [ -f $out/dfhack-run ]; then
+      wrapProgram $out/dfhack-run \
+        --inherit-argv0 \
+        --suffix PATH : ${
+          lib.makeBinPath [
+            coreutils
+          ]
+        }
+    fi
+
+    # Create a dfhackrc that changes to the correct home directory.
+    cat <<EOF > $out/.dfhackrc
+    #!/usr/bin/env bash
+    # nixpkgs dfhackrc helper
+    if [ -d "\$NIXPKGS_DF_HOME" ]; then
+      cd "\$NIXPKGS_DF_HOME"
+      DF_DIR="\$NIXPKGS_DF_HOME"
+    fi
+    export DF_DIR
+    EOF
+  '';
+
+  passthru = {
+    inherit dfVersion;
+  };
+
+  meta = {
+    description = "Memory hacking library for Dwarf Fortress and a set of tools that use it";
+    homepage = "https://github.com/DFHack/dfhack/";
+    license = licenses.zlib;
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+    ];
+    maintainers = with maintainers; [
+      robbinch
+      a1russell
+      cizra
+      numinit
+    ];
+  };
+}
diff --git a/pkgs/by-name/dw/dwarf-fortress/dfhack/use-df-linux-dir.patch b/pkgs/by-name/dw/dwarf-fortress/dfhack/use-df-linux-dir.patch
new file mode 100644
index 000000000000..8b8fcabfdd62
--- /dev/null
+++ b/pkgs/by-name/dw/dwarf-fortress/dfhack/use-df-linux-dir.patch
@@ -0,0 +1,25 @@
+diff --git a/library/modules/Filesystem.cpp b/library/modules/Filesystem.cpp
+index 7a6b09a50..d5827f016 100644
+--- a/library/modules/Filesystem.cpp
++++ b/library/modules/Filesystem.cpp
+@@ -232,17 +232,10 @@ std::filesystem::path Filesystem::canonicalize(std::filesystem::path p) noexcept
+ 
+ std::filesystem::path Filesystem::getInstallDir() noexcept
+ {
+-    return std::filesystem::path{ DFSDL::DFSDL_GetBasePath() };
++    return std::filesystem::path{ DFSDL::DFSDL_GetPrefPath("", "df_linux") };
+ }
+ 
+ std::filesystem::path Filesystem::getBaseDir() noexcept
+ {
+-    auto getsavebase = []() {
+-        // assume portable mode is _on_ if init is missing
+-        if (!df::global::init || df::global::init->media.flag.is_set(df::enums::init_media_flags::PORTABLE_MODE))
+-            return DFSDL::DFSDL_GetBasePath();
+-        else
+-            return DFSDL::DFSDL_GetPrefPath("Bay 12 Games", "Dwarf Fortress");
+-        };
+-    return std::filesystem::path{ getsavebase() };
++    return std::filesystem::path{ DFSDL::DFSDL_GetPrefPath("", "df_linux") };
+ }
+
diff --git a/pkgs/by-name/dw/dwarf-fortress/dwarf-therapist/default.nix b/pkgs/by-name/dw/dwarf-fortress/dwarf-therapist/default.nix
new file mode 100644
index 000000000000..a9d04d70ddb8
--- /dev/null
+++ b/pkgs/by-name/dw/dwarf-fortress/dwarf-therapist/default.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  qtbase,
+  qtdeclarative,
+  cmake,
+  ninja,
+  dfVersions,
+
+  # see: https://github.com/Dwarf-Therapist/Dwarf-Therapist/releases
+  version ? dfVersions.therapist.version,
+  maxDfVersion ? dfVersions.therapist.maxDfVersion,
+  hash ? dfVersions.therapist.git.outputHash,
+}:
+
+stdenv.mkDerivation {
+  pname = "dwarf-therapist";
+
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "Dwarf-Therapist";
+    repo = "Dwarf-Therapist";
+    tag = "v${version}";
+    inherit hash;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+  buildInputs = [
+    qtbase
+    qtdeclarative
+  ];
+
+  enableParallelBuilding = true;
+
+  cmakeFlags = [
+    "-GNinja"
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+  ];
+
+  installPhase =
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        mkdir -p $out/Applications
+        cp -r DwarfTherapist.app $out/Applications
+      ''
+    else
+      null;
+
+  dontWrapQtApps = true;
+
+  passthru = {
+    inherit maxDfVersion;
+  };
+
+  meta = {
+    mainProgram = "dwarftherapist";
+    description = "Tool to manage dwarves in a running game of Dwarf Fortress";
+    maintainers = with lib.maintainers; [
+      bendlas
+      numinit
+    ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.x86;
+    homepage = "https://github.com/Dwarf-Therapist/Dwarf-Therapist";
+  };
+}
diff --git a/pkgs/by-name/dw/dwarf-fortress/dwarf-therapist/dwarf-therapist.in b/pkgs/by-name/dw/dwarf-fortress/dwarf-therapist/dwarf-therapist.in
new file mode 100644
index 000000000000..5ae0a35b5e20
--- /dev/null
+++ b/pkgs/by-name/dw/dwarf-fortress/dwarf-therapist/dwarf-therapist.in
@@ -0,0 +1,25 @@
+#!@stdenv_shell@ -e
+
+[ -z "$DT_DIR" ] && DT_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/dwarftherapist"
+
+install_dir="@install@"
+therapist_dir="@therapist@"
+
+@cat@ <<EOF >&2
+Using $DT_DIR as Dwarf Therapist overlay directory.
+EOF
+
+update_path() {
+  local path="$1"
+
+  @mkdir@ -p "$DT_DIR/$(@dirname@ "$path")"
+  if [ ! -e "$DT_DIR/$path" ] || [ -L "$DT_DIR/$path" ]; then
+    @rm@ -f "$DT_DIR/$path"
+    @ln@ -s "$install_dir/share/dwarftherapist/$path" "$DT_DIR/$path"
+  fi
+}
+
+cd "$install_dir/share/dwarftherapist"
+update_path memory_layouts
+
+exec "$therapist_dir/bin/dwarftherapist" "$@"
diff --git a/pkgs/by-name/dw/dwarf-fortress/dwarf-therapist/wrapper.nix b/pkgs/by-name/dw/dwarf-fortress/dwarf-therapist/wrapper.nix
new file mode 100644
index 000000000000..7fc0ecc31643
--- /dev/null
+++ b/pkgs/by-name/dw/dwarf-fortress/dwarf-therapist/wrapper.nix
@@ -0,0 +1,136 @@
+{
+  lib,
+  stdenv,
+  writeText,
+  dwarf-therapist,
+  dwarf-fortress,
+  dfhack,
+  mkDfWrapper,
+  replaceVars,
+  coreutils,
+  wrapQtAppsHook,
+  expect,
+  xvfb-run,
+}:
+
+let
+  platformSlug =
+    let
+      prefix = if dwarf-fortress.baseVersion >= 50 then "-classic_" else "_";
+      base = if stdenv.hostPlatform.is32bit then "linux32" else "linux64";
+    in
+    prefix + base;
+  inifile = "linux/v0.${toString dwarf-fortress.baseVersion}.${dwarf-fortress.patchVersion}${platformSlug}.ini";
+  unsupportedVersion = lib.versionOlder dwarf-therapist.maxDfVersion dwarf-fortress.dfVersion;
+
+  # Used to run dfhack to produce a Therapist ini file for the current memory map.
+  # See: http://www.bay12forums.com/smf/index.php?topic=168411.msg8532557#msg8532557
+  dfHackExpectScript = writeText "dfhack.exp" ''
+    spawn xvfb-run dfhack +devel/export-dt-ini
+    expect "DFHack is ready. Have a nice day!"
+    send "die\r"
+  '';
+
+  dfHackWrapper = mkDfWrapper {
+    inherit dwarf-fortress dfhack;
+    enableDFHack = true;
+  };
+in
+
+stdenv.mkDerivation {
+  pname = "dwarf-therapist";
+  inherit (dwarf-therapist) version meta maxDfVersion;
+  inherit (dwarf-fortress) dfVersion;
+
+  wrapper = replaceVars ./dwarf-therapist.in {
+    stdenv_shell = "${stdenv.shell}";
+    rm = "${coreutils}/bin/rm";
+    ln = "${coreutils}/bin/ln";
+    cat = "${coreutils}/bin/cat";
+    mkdir = "${coreutils}/bin/mkdir";
+    dirname = "${coreutils}/bin/dirname";
+    therapist = "${dwarf-therapist}";
+    # replaced in buildCommand
+    install = null;
+  };
+
+  paths = [ dwarf-therapist ];
+
+  nativeBuildInputs = [
+    wrapQtAppsHook
+  ]
+  ++ lib.optionals unsupportedVersion [
+    expect
+    xvfb-run
+    dfHackWrapper
+  ];
+
+  passthru = { inherit dwarf-fortress dwarf-therapist; };
+
+  buildCommand =
+    lib.optionalString unsupportedVersion ''
+      fixupMemoryMaps() (
+        local output="$1"
+        local orig_md5="$2"
+        local patched_md5="$3"
+        echo "It doesn't support DF $dfVersion out of the box, so we're doing it the hard way."
+        export HOME="$(mktemp -dt dfhack.XXXXXX)"
+        export XDG_DATA_HOME="$HOME/.local/share"
+        expect ${dfHackExpectScript} | tr -d '\r'
+        local ini="$XDG_DATA_HOME/df_linux/therapist.ini"
+        if [ -f "$ini" ]; then
+          if grep -q "$patched_md5" "$ini"; then
+            cp -v "$ini" "$output"
+          else
+            echo "Couldn't find MD5 ($patched_md5) in $ini"
+            exit 1
+          fi
+        else
+          echo "Couldn't find $ini!"
+          exit 1
+        fi
+      )
+    ''
+    + lib.optionalString (!unsupportedVersion) ''
+      fixupMemoryMaps() {
+        echo "It should support DF $dfVersion, but we couldn't find any memory maps."
+        echo "This is a nixpkgs bug, please report it!"
+        exit 1
+      }
+    ''
+    + ''
+      mkdir -p $out/bin
+
+      install -Dm755 $wrapper $out/bin/dwarftherapist
+      ln -s $out/bin/dwarftherapist $out/bin/DwarfTherapist
+
+      substituteInPlace $out/bin/dwarftherapist \
+        --subst-var-by install $out
+      wrapQtApp $out/bin/dwarftherapist
+
+      # Fix up memory layouts
+      input_file="${dwarf-therapist}/share/dwarftherapist/memory_layouts/${inifile}"
+      output_file="$out/share/dwarftherapist/memory_layouts/${inifile}"
+      rm -f "$output_file"
+      mkdir -p "$(dirname -- "$output_file")"
+
+      orig_md5=$(cat "${dwarf-fortress}/hash.md5.orig" | cut -c1-8)
+      patched_md5=$(cat "${dwarf-fortress}/hash.md5" | cut -c1-8)
+
+      if [ -f "$input_file" ]; then
+        echo "[Dwarf Therapist Wrapper] Fixing Dwarf Fortress MD5 prefix:"
+        echo "  Input:   $input_file"
+        echo "  Search:  $orig_md5"
+        echo "  Output:  $output_file"
+        echo "  Replace: $patched_md5"
+
+        substitute "$input_file" "$output_file" --replace-fail "$orig_md5" "$patched_md5"
+      else
+        echo "[Dwarf Therapist Wrapper] OH NO! No memory maps found!"
+        echo "This version of Therapist ($dfVersion) has max DF version $maxDfVersion."
+        fixupMemoryMaps "$output_file" "$orig_md5" "$patched_md5"
+      fi
+    '';
+
+  preferLocalBuild = true;
+}
diff --git a/pkgs/by-name/dw/dwarf-fortress/game.nix b/pkgs/by-name/dw/dwarf-fortress/game.nix
new file mode 100644
index 000000000000..e5d52e9cb85a
--- /dev/null
+++ b/pkgs/by-name/dw/dwarf-fortress/game.nix
@@ -0,0 +1,201 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  SDL,
+  SDL2,
+  SDL2_image,
+  SDL2_mixer,
+  fmodex,
+  dwarf-fortress-unfuck,
+  autoPatchelfHook,
+
+  # Our own "unfuck" libs for macOS
+  ncurses,
+  gcc,
+
+  dfVersion,
+  dfVersions,
+}:
+
+let
+  inherit (lib)
+    attrNames
+    elemAt
+    getAttr
+    getLib
+    hasAttr
+    licenses
+    maintainers
+    optional
+    optionals
+    optionalString
+    splitVersion
+    toInt
+    ;
+
+  # Map Dwarf Fortress platform names to Nixpkgs platform names.
+  platforms = {
+    x86_64-linux = "linux";
+  };
+
+  dfVersionTuple = splitVersion dfVersion;
+  dfVersionBaseIndex =
+    let
+      x = (builtins.length dfVersionTuple) - 2;
+    in
+    if x >= 0 then x else 0;
+  baseVersion = toInt (elemAt dfVersionTuple dfVersionBaseIndex);
+  patchVersion = elemAt dfVersionTuple (dfVersionBaseIndex + 1);
+
+  isAtLeast50 = baseVersion >= 50;
+  enableUnfuck =
+    !isAtLeast50
+    && dwarf-fortress-unfuck != null
+    && (dwarf-fortress-unfuck.dfVersion or null) == dfVersion;
+
+  game =
+    if hasAttr dfVersion dfVersions.game.versions then
+      (getAttr dfVersion dfVersions.game.versions).df
+    else
+      throw "Unknown Dwarf Fortress version: ${dfVersion}";
+  dfPlatform =
+    if hasAttr stdenv.hostPlatform.system platforms then
+      getAttr stdenv.hostPlatform.system platforms
+    else
+      throw "Unsupported system: ${stdenv.hostPlatform.system}";
+  url =
+    if hasAttr dfPlatform game.urls then
+      getAttr dfPlatform game.urls
+    else
+      throw "Unsupported dfPlatform: ${dfPlatform}";
+  exe =
+    if stdenv.hostPlatform.isLinux then
+      if baseVersion >= 50 then "dwarfort" else "libs/Dwarf_Fortress"
+    else
+      "dwarfort.exe";
+in
+
+stdenv.mkDerivation {
+  pname = "dwarf-fortress";
+  version = dfVersion;
+
+  src = fetchurl {
+    inherit (url) url;
+    hash = url.outputHash;
+  };
+
+  sourceRoot = ".";
+
+  postUnpack = ''
+    directory=${
+      if stdenv.hostPlatform.isLinux then
+        "df_linux"
+      else if stdenv.hostPlatform.isDarwin then
+        "df_osx"
+      else
+        throw "Unsupported system"
+    }
+    if [ -d "$directory" ]; then
+      mv "$directory/"* .
+    fi
+  '';
+
+  nativeBuildInputs = optional stdenv.hostPlatform.isLinux autoPatchelfHook;
+  buildInputs =
+    optionals isAtLeast50 [
+      SDL2
+      SDL2_image
+      SDL2_mixer
+    ]
+    ++ optional (!isAtLeast50) SDL
+    ++ optional enableUnfuck dwarf-fortress-unfuck
+    ++ [ (lib.getLib stdenv.cc.cc) ];
+
+  installPhase = ''
+    runHook preInstall
+
+    exe=$out/${exe}
+    mkdir -p $out
+    cp -r * $out
+
+    # Clean up OS X detritus in the tarball.
+    find $out -type f -name '._*' -exec rm -rf {} \;
+
+    # Lots of files are +x in the newer releases...
+    find $out -type d -exec chmod 0755 {} \;
+    find $out -type f -exec chmod 0644 {} \;
+    chmod +x $exe
+    [ -f $out/df ] && chmod +x $out/df
+    [ -f $out/run_df ] && chmod +x $out/run_df
+
+    # We don't need any of these since they will just break autoPatchelf on <version 50.
+    [ -d $out/libs ] && rm -rf $out/libs/*.so $out/libs/*.so.* $out/libs/*.dylib
+
+    # Store the original hash
+    md5sum $exe | awk '{ print $1 }' > $out/hash.md5.orig
+    echo "Original MD5: $(<$out/hash.md5.orig)" >&2
+  ''
+  + optionalString stdenv.hostPlatform.isDarwin ''
+    # My custom unfucked dwarfort.exe for macOS. Can't use
+    # absolute paths because original doesn't have enough
+    # header space. Someone plz break into Tarn's house & put
+    # -headerpad_max_install_names into his LDFLAGS.
+
+    ln -s ${getLib ncurses}/lib/libncurses.dylib $out/libs
+    ln -s ${getLib gcc.cc}/lib/libstdc++.6.dylib $out/libs
+    ln -s ${getLib gcc.cc}/lib/libgcc_s.1.dylib $out/libs
+    ln -s ${getLib fmodex}/lib/libfmodex.dylib $out/libs
+
+    install_name_tool \
+      -change /usr/lib/libncurses.5.4.dylib \
+              @executable_path/libs/libncurses.dylib \
+      -change /usr/local/lib/x86_64/libstdc++.6.dylib \
+              @executable_path/libs/libstdc++.6.dylib \
+      $exe
+  ''
+  + ''
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    recompute_hash() {
+      # Store the new hash as the very last step.
+      exe=$out/${exe}
+      md5sum $exe | awk '{ print $1 }' > $out/hash.md5
+      echo "Patched MD5: $(<$out/hash.md5)" >&2
+    }
+
+    # Ensure that this runs after autoPatchelfHook.
+    trap recompute_hash EXIT
+  '';
+
+  passthru = {
+    inherit
+      baseVersion
+      patchVersion
+      dfVersion
+      exe
+      ;
+    updateScript = {
+      command = [ ./update.rb ];
+      attrPath = "dwarf-fortress-packages";
+      supportedFeatures = [ "commit" ];
+    };
+  };
+
+  meta = {
+    description = "Single-player fantasy game with a randomly generated adventure world";
+    homepage = "https://www.bay12games.com/dwarves/";
+    license = licenses.unfreeRedistributable;
+    platforms = attrNames platforms;
+    maintainers = with maintainers; [
+      a1russell
+      robbinch
+      roconnor
+      numinit
+      shazow
+    ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+}
diff --git a/pkgs/by-name/dw/dwarf-fortress/lazy-pack.nix b/pkgs/by-name/dw/dwarf-fortress/lazy-pack.nix
new file mode 100644
index 000000000000..f6333355c157
--- /dev/null
+++ b/pkgs/by-name/dw/dwarf-fortress/lazy-pack.nix
@@ -0,0 +1,82 @@
+{
+  stdenvNoCC,
+  lib,
+  buildEnv,
+  df-games,
+  themes,
+  latestVersion,
+  versionToName,
+  dfVersion ? latestVersion,
+  # This package should, at any given time, provide an opinionated "optimal"
+  # DF experience. It's the equivalent of the Lazy Newbie Pack, that is, and
+  # should contain every utility available unless you disable them.
+  enableDFHack ? stdenvNoCC.hostPlatform.isLinux,
+  enableTWBT ? enableDFHack,
+  enableSoundSense ? true,
+  enableStoneSense ? true,
+  enableDwarfTherapist ? true,
+  enableLegendsBrowser ? true,
+  legends-browser,
+  theme ? themes.phoebus,
+  # General config options:
+  enableIntro ? true,
+  enableTruetype ? null, # defaults to 24, see init.txt
+  enableFPS ? false,
+  enableTextMode ? false,
+  enableSound ? true,
+}:
+
+let
+  inherit (lib)
+    getAttr
+    hasAttr
+    licenses
+    maintainers
+    optional
+    platforms
+    ;
+
+  dfGame = versionToName dfVersion;
+  dwarf-fortress =
+    if hasAttr dfGame df-games then
+      getAttr dfGame df-games
+    else
+      throw "Unknown Dwarf Fortress version: ${dfVersion}";
+  dwarf-therapist = dwarf-fortress.dwarf-therapist;
+
+  mainProgram = if enableDFHack then "dfhack" else "dwarf-fortress";
+in
+buildEnv {
+  pname = "dwarf-fortress-full";
+  version = dfVersion;
+  paths = [
+    (dwarf-fortress.override {
+      inherit
+        enableDFHack
+        enableTWBT
+        enableSoundSense
+        enableStoneSense
+        theme
+        enableIntro
+        enableTruetype
+        enableFPS
+        enableTextMode
+        enableSound
+        ;
+    })
+  ]
+  ++ optional enableDwarfTherapist dwarf-therapist
+  ++ optional enableLegendsBrowser legends-browser;
+
+  meta = {
+    inherit mainProgram;
+    description = "Opinionated wrapper for Dwarf Fortress";
+    maintainers = with maintainers; [
+      Baughn
+      numinit
+    ];
+    license = licenses.mit;
+    platforms = platforms.all;
+    homepage = "https://github.com/NixOS/nixpkgs/";
+  };
+}
diff --git a/pkgs/by-name/dw/dwarf-fortress/legends-browser/default.nix b/pkgs/by-name/dw/dwarf-fortress/legends-browser/default.nix
new file mode 100644
index 000000000000..708e0d719cae
--- /dev/null
+++ b/pkgs/by-name/dw/dwarf-fortress/legends-browser/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildEnv,
+  writeShellScriptBin,
+  fetchurl,
+  jre,
+}:
+
+let
+  version = "1.19.2";
+
+  jar = fetchurl {
+    url = "https://github.com/robertjanetzko/LegendsBrowser/releases/download/${version}/legendsbrowser-${version}.jar";
+    hash = "sha256-jkv7InwaRn0K3VAa0LqkYpH6TnrT/tGYBtbvNGM6t98=";
+  };
+
+  script = writeShellScriptBin "legends-browser" ''
+    set -eu
+    BASE="$HOME/.local/share/df_linux/legends-browser/"
+    mkdir -p "$BASE"
+    cd "$BASE"
+    if [[ ! -e legendsbrowser.properties ]]; then
+      echo 'Creating initial configuration for legends-browser'
+      echo "last=$(cd ..; pwd)" > legendsbrowser.properties
+    fi
+    exec ${jre}/bin/java -jar ${jar}
+  '';
+in
+
+buildEnv {
+  inherit version;
+  pname = "legends-browser";
+  paths = [ script ];
+
+  meta = {
+    description = "Multi-platform, open source, java-based legends viewer for dwarf fortress";
+    maintainers = with lib.maintainers; [
+      Baughn
+      numinit
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    homepage = "https://github.com/robertjanetzko/LegendsBrowser";
+  };
+}
diff --git a/pkgs/by-name/dw/dwarf-fortress/package.nix b/pkgs/by-name/dw/dwarf-fortress/package.nix
new file mode 100644
index 000000000000..946f189f8188
--- /dev/null
+++ b/pkgs/by-name/dw/dwarf-fortress/package.nix
@@ -0,0 +1,8 @@
+{
+  dwarf-fortress-packages,
+  ...
+}@args:
+
+# The latest Dwarf Fortress with the default wrapper; see default.nix.
+# Override arguments are passed on to the wrapper.
+dwarf-fortress-packages.dwarf-fortress.override (removeAttrs args [ "dwarf-fortress-packages" ])
diff --git a/pkgs/by-name/dw/dwarf-fortress/soundsense.nix b/pkgs/by-name/dw/dwarf-fortress/soundsense.nix
new file mode 100644
index 000000000000..fdb25bd10598
--- /dev/null
+++ b/pkgs/by-name/dw/dwarf-fortress/soundsense.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  dos2unix,
+  soundPack ? stdenv.mkDerivation {
+    name = "soundsense-soundpack";
+    src = fetchzip {
+      url = "https://df.zweistein.cz/soundsense/soundpack.zip";
+      hash = "sha256-yjlhBLYYv/FXsk5IpiZNDG2ugDldaD5mf+Dyc6es4GM=";
+    };
+    installPhase = ''
+      cp -r . $out
+    '';
+  },
+}:
+
+stdenv.mkDerivation rec {
+  version = "2016-1_196";
+  dfVersion = "0.44.12";
+  inherit soundPack;
+  pname = "soundsense";
+  src = fetchzip {
+    url = "https://df.zweistein.cz/soundsense/soundSense_${version}.zip";
+    hash = "sha256-c+LOUxmJaZ3VqVOBYSQypiZxWyNAXOlRQVD3QZPReb4=";
+  };
+  nativeBuildInputs = [ dos2unix ];
+  buildPhase = ''
+    dos2unix soundSense.sh
+    chmod +x soundSense.sh
+  '';
+  installPhase = ''
+    mkdir $out
+    cp -R . $out/soundsense
+    ln -s $out/soundsense/dfhack $out/hack
+    ln -s $soundPack $out/soundsense/packs
+  '';
+  passthru = { inherit version dfVersion; };
+  meta = {
+    description = "Plays sound based on Dwarf Fortress game logs";
+    maintainers = with lib.maintainers; [
+      numinit
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.all;
+    homepage = "https://df.zweistein.cz/soundsense";
+  };
+}
diff --git a/pkgs/by-name/dw/dwarf-fortress/themes/default.nix b/pkgs/by-name/dw/dwarf-fortress/themes/default.nix
new file mode 100644
index 000000000000..0c89c9cfa339
--- /dev/null
+++ b/pkgs/by-name/dw/dwarf-fortress/themes/default.nix
@@ -0,0 +1,32 @@
+{ lib, fetchFromGitHub, ... }:
+
+let
+  inherit (lib)
+    importJSON
+    licenses
+    listToAttrs
+    maintainers
+    platforms
+    ;
+in
+
+listToAttrs (
+  map (v: {
+    inherit (v) name;
+    value = fetchFromGitHub {
+      pname = v.name;
+      version = v.version;
+      owner = "DFgraphics";
+      repo = v.name;
+      rev = v.version;
+      sha256 = v.sha256;
+      meta = {
+        platforms = platforms.all;
+        maintainers = [
+          maintainers.shazow
+        ];
+        license = licenses.unfree;
+      };
+    };
+  }) (importJSON ./themes.json)
+)
diff --git a/pkgs/by-name/dw/dwarf-fortress/themes/themes.json b/pkgs/by-name/dw/dwarf-fortress/themes/themes.json
new file mode 100644
index 000000000000..1b2449addf40
--- /dev/null
+++ b/pkgs/by-name/dw/dwarf-fortress/themes/themes.json
@@ -0,0 +1,87 @@
+[
+  {
+    "name": "afro-graphics",
+    "version": "47.05",
+    "sha256": "0gqrxb4bbx1h93xjz4ygd7yp8g5barj2zc6y7xvr94ww8b9a2r28"
+  },
+  {
+    "name": "autoreiv",
+    "version": "47.01",
+    "sha256": "1c2xchlfq7ajpcq8qgrzkw5yfgm0k3fiwq6n7l4724dlbim3rjp2"
+  },
+  {
+    "name": "cla",
+    "version": "0.47.xx-v26.3",
+    "sha256": "0ca81r3821jja4pqib75qxcsgg3s0wxzyq1jb4jc0495cvzxw7qa"
+  },
+  {
+    "name": "dfgraphics",
+    "version": "42.05",
+    "sha256": "18xyqn458hh8l2qgbvrvz17nbp6yk91d7rqlxlp1g5wr9qfq28rp"
+  },
+  {
+    "name": "gemset",
+    "version": "47.05",
+    "sha256": "1ivsbj71w3zwxnaz0405xhqhn4yzdfziijc0s0vmbmcphhhqnjaj"
+  },
+  {
+    "name": "ironhand",
+    "version": "47.05",
+    "sha256": "003yrwishkzf6nvr6xlldbnd3x7rf5ds7l91mc0npdq1lcl0br9w"
+  },
+  {
+    "name": "jolly-bastion",
+    "version": "47.04",
+    "sha256": "0799ad90g62nvpdcl6zq3vr2nvfc62lprm4br9n2hbs8wgrra6rq"
+  },
+  {
+    "name": "mayday",
+    "version": "47.05",
+    "sha256": "17sdvr9a98xx5r2nrr3m4jlddvlb4h6qlch8r23g9g4mj0hsifnj"
+  },
+  {
+    "name": "meph",
+    "version": "47.05_v5.5.1-V",
+    "sha256": "1kiqxiqw686dii5x7zav2nsw15csg0grv4h8hrb764rl4fw6x9nl"
+  },
+  {
+    "name": "obsidian",
+    "version": "47.05",
+    "sha256": "1dkwdwm52fsj4gqqqr5vppbsk8a4kd3i7d3qawawgl0qn6q139xs"
+  },
+  {
+    "name": "phoebus",
+    "version": "47.05",
+    "sha256": "18pn3dqyk9hp82gva92c6y3vk52s366rrx74rdnvahswdr5dmq4d"
+  },
+  {
+    "name": "rally-ho",
+    "version": "47.05",
+    "sha256": "1h3jqq0yq2rbzbl70sq85lgdpwswczpay16kqfwq1n8zdisl4gqn"
+  },
+  {
+    "name": "spacefox",
+    "version": "47.05a",
+    "sha256": "1y1rbsxr1m0mb2k02q6gh24c4nyqc9lw98dvfckp2bzc5f9cx3ks"
+  },
+  {
+    "name": "taffer",
+    "version": "47.04",
+    "sha256": "1ly2sc0pb2kybb8grj19zx372whblmd0bj8p64akpi2rrywi13sy"
+  },
+  {
+    "name": "tergel",
+    "version": "47.01",
+    "sha256": "142sd1i11vvirn68rp4gqzl67ww597df1lc57ycnpnz0n3q39kxy"
+  },
+  {
+    "name": "vettlingr",
+    "version": "47.05",
+    "sha256": "0s1vy3ssp1hk8f6wlkz09xy5v747dpbsgw5vi6i1mq3lnlcy68vq"
+  },
+  {
+    "name": "wanderlust",
+    "version": "47.04",
+    "sha256": "1z56m8zplq5d18sbkwg5lwcy8iwfa5hbxixsm3hdxm04qyld1z89"
+  }
+]
diff --git a/pkgs/by-name/dw/dwarf-fortress/themes/update.sh b/pkgs/by-name/dw/dwarf-fortress/themes/update.sh
new file mode 100755
index 000000000000..1b652bf49943
--- /dev/null
+++ b/pkgs/by-name/dw/dwarf-fortress/themes/update.sh
@@ -0,0 +1,8 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i bash -p jq nix coreutils curl nix-prefetch-git
+
+curl "https://api.github.com/users/dfgraphics/repos" | jq -r '.[].name | ascii_downcase' | while read repo; do
+    version="$(curl "https://api.github.com/repos/DFgraphics/${repo}/releases/latest" | jq -r .tag_name)"
+    sha256="$(nix-prefetch-git "https://github.com/DFgraphics/${repo}" "${version}" | jq -r ".sha256")"
+    echo "{}" | jq ".name=\"${repo}\" | .version=\"${version}\" | .sha256=\"${sha256}\""
+done | jq -s . > themes.json
diff --git a/pkgs/by-name/dw/dwarf-fortress/twbt/default.nix b/pkgs/by-name/dw/dwarf-fortress/twbt/default.nix
new file mode 100644
index 000000000000..85cca0998fbc
--- /dev/null
+++ b/pkgs/by-name/dw/dwarf-fortress/twbt/default.nix
@@ -0,0 +1,83 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchurl,
+  unzip,
+  dfVersion,
+}:
+
+let
+  inherit (lib)
+    getAttr
+    hasAttr
+    licenses
+    maintainers
+    platforms
+    ;
+
+  twbt-releases = {
+    "0.44.12" = {
+      twbtRelease = "6.54";
+      hash = "sha256-cKomZmTLHab9K8k0pZsB2uMf3D5/SVhy2GRusLdp7oE=";
+      prerelease = false;
+    };
+    "0.47.05" = {
+      twbtRelease = "6.xx";
+      dfhackRelease = "0.47.05-r8";
+      hash = "sha256-qiNs6iMAUNGiq0kpXqEs4u4Wcrjf6/qA/dzBe947Trc=";
+      prerelease = false;
+    };
+  };
+
+  release =
+    if hasAttr dfVersion twbt-releases then
+      getAttr dfVersion twbt-releases
+    else
+      throw "[TWBT] Unsupported Dwarf Fortress version: ${dfVersion}";
+in
+
+stdenvNoCC.mkDerivation rec {
+  pname = "twbt";
+  version = release.twbtRelease;
+
+  src = fetchurl {
+    url =
+      if version == "6.xx" then
+        "https://github.com/thurin/df-twbt/releases/download/${release.dfhackRelease}/twbt-${version}-linux64-${release.dfhackRelease}.zip"
+      else
+        "https://github.com/mifki/df-twbt/releases/download/v${version}/twbt-${version}-linux.zip";
+    inherit (release) hash;
+  };
+
+  sourceRoot = ".";
+
+  outputs = [
+    "lib"
+    "art"
+    "out"
+  ];
+
+  nativeBuildInputs = [ unzip ];
+
+  installPhase = ''
+    mkdir -p $lib/hack/{plugins,lua} $art/data/art
+    cp -a */twbt.plug.so $lib/hack/plugins/
+    cp -a *.lua $lib/hack/lua/
+    cp -a *.png $art/data/art/
+  '';
+
+  passthru = {
+    inherit dfVersion;
+  };
+
+  meta = {
+    description = "Plugin for Dwarf Fortress / DFHack that improves various aspects of the game interface";
+    maintainers = with maintainers; [
+      Baughn
+      numinit
+    ];
+    license = licenses.mit;
+    platforms = platforms.linux;
+    homepage = "https://github.com/mifki/df-twbt";
+  };
+}
diff --git a/pkgs/by-name/dw/dwarf-fortress/unfuck.nix b/pkgs/by-name/dw/dwarf-fortress/unfuck.nix
new file mode 100644
index 000000000000..9eceacb2e9e4
--- /dev/null
+++ b/pkgs/by-name/dw/dwarf-fortress/unfuck.nix
@@ -0,0 +1,140 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  libGL,
+  libsm,
+  SDL,
+  SDL_image,
+  SDL_ttf,
+  glew,
+  openal-soft,
+  ncurses,
+  glib,
+  gtk2,
+  gtk3,
+  libsndfile,
+  zlib,
+  dfVersion,
+  pkg-config,
+}:
+
+let
+  inherit (lib)
+    getAttr
+    hasAttr
+    licenses
+    maintainers
+    platforms
+    versionOlder
+    ;
+
+  unfuck-releases = {
+    "0.44.12" = {
+      unfuckRelease = "0.44.12";
+      owner = "svenstaro";
+      rev = "0.44.12";
+      hash = "sha256-f9vDe3Q3Vl2hFLCPSzYtqyv9rLKBKEnARZTu0MKaX88=";
+    };
+    "0.47.05" = {
+      unfuckRelease = "0.47.05-final";
+      owner = "cizra";
+      rev = "29fddba2ad92039b95d8873b9b05bbded7111fd0";
+      hash = "sha256-ogeHYvyaJMhU3yXMAS0XwJ/H/15H9iXNusnmcbfPWOo=";
+    };
+  };
+
+  release =
+    if hasAttr dfVersion unfuck-releases then
+      getAttr dfVersion unfuck-releases
+    else
+      throw "[unfuck] Unknown Dwarf Fortress version: ${dfVersion}";
+in
+
+stdenv.mkDerivation {
+  pname = "dwarf_fortress_unfuck";
+  version = release.unfuckRelease;
+
+  src = fetchFromGitHub {
+    repo = "dwarf_fortress_unfuck";
+    inherit (release) owner rev hash;
+  };
+
+  patches = lib.optionals (versionOlder release.unfuckRelease "0.47.05") [
+    (fetchpatch {
+      name = "fix-noreturn-returning.patch";
+      url = "https://github.com/svenstaro/dwarf_fortress_unfuck/commit/6dcfe5ae869fddd51940c6c37a95f7bc639f4389.patch";
+      hash = "sha256-b9eI3iR7dmFqCrktPyn6QJ9U2A/7LvfYRS+vE3BOaqk=";
+    })
+    (fetchpatch {
+      name = "use-the-glew-cmake-target.patch";
+      url = "https://github.com/svenstaro/dwarf_fortress_unfuck/commit/abd2961836ace8cf6277ceff997b02704c6edd7a.patch";
+      hash = "sha256-2VS/Mvhl6oLoMcH4x3hX9RO0VrHha8hhkdKwN0ZfUTs=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)"
+
+    sed -i "1i #include <cstdint>" g_src/files.h
+  '';
+
+  cmakeFlags = [
+    "-DGTK2_GLIBCONFIG_INCLUDE_DIR=${glib.out}/lib/glib-2.0/include"
+    "-DGTK2_GDKCONFIG_INCLUDE_DIR=${gtk2.out}/lib/gtk-2.0/include"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+  buildInputs = [
+    libsm
+    SDL
+    SDL_image
+    SDL_ttf
+    glew
+    openal-soft
+    ncurses
+    libsndfile
+    zlib
+    libGL
+  ]
+  # switched to gtk3 in 0.47.05
+  ++ (
+    if versionOlder release.unfuckRelease "0.47.05" then
+      [
+        gtk2
+      ]
+    else
+      [
+        gtk3
+      ]
+  );
+
+  # Don't strip unused symbols; dfhack hooks into some of them.
+  dontStrip = true;
+
+  installPhase = ''
+    install -D -m755 ../build/libgraphics.so $out/lib/libgraphics.so
+  '';
+
+  # Breaks dfhack because of inlining.
+  hardeningDisable = [ "fortify" ];
+
+  passthru = { inherit dfVersion; };
+
+  meta = {
+    description = "Unfucked multimedia layer for Dwarf Fortress";
+    homepage = "https://github.com/svenstaro/dwarf_fortress_unfuck";
+    license = licenses.free;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [
+      numinit
+      cizra
+    ];
+  };
+}
diff --git a/pkgs/by-name/dw/dwarf-fortress/update.rb b/pkgs/by-name/dw/dwarf-fortress/update.rb
new file mode 100755
index 000000000000..5193fd78fe49
--- /dev/null
+++ b/pkgs/by-name/dw/dwarf-fortress/update.rb
@@ -0,0 +1,655 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i ruby -p "ruby.withPackages (ps: with ps; [ curb nokogiri ])" nix-prefetch-git
+
+require 'set'
+require 'json'
+require 'uri'
+require 'shellwords'
+require 'erb'
+require 'rubygems'
+require 'curb'
+require 'nokogiri'
+
+# Performs a GET to an arbitrary address.
+# +url+:: the URL
+def get url, &block
+  curl = Curl::Easy.new(url) do |http|
+    http.follow_location = false
+    http.headers['User-Agent'] = 'nixpkgs dwarf fortress update bot'
+    yield http if block_given?
+  end
+
+  curl.perform
+  curl.body_str
+end
+
+# Performs a GET on the Github API.
+# +url+:: the relative URL to api.github.com
+def get_gh url, &block
+  ret = get URI.join('https://api.github.com/', url) do |http|
+    http.headers['Accept'] = 'application/vnd.github+json'
+    http.headers['Authorization'] = "Bearer #{ENV['GH_TOKEN']}" if ENV.include?('GH_TOKEN')
+    http.headers['X-GitHub-Api-Version'] = '2022-11-28'
+    yield http if block_given?
+  end
+  JSON.parse(ret, symbolize_names: true)
+end
+
+def normalize_keys hash
+  Hash[hash.map {
+    [
+      _1.to_s,
+      _2.is_a?(Hash) ? normalize_keys(_2) : _2
+    ]
+  }]
+end
+
+module Mergeable
+  # Merges this Mergeable with something else.
+  # +other+:: The other Mergeable.
+  def merge other
+    if !other
+      return self
+    end
+
+    if !other.is_a?(Mergeable) || self.members != other.members
+      raise "invalid right-hand operand for merge: #{other.members}"
+    end
+
+    hash = {}
+    self.members.each do |member|
+      if @@expensive && @@expensive.include?(member)
+        # Already computed
+        hash[member] = other[member] || self.send(member)
+      elsif self.send(member) && self.send(member).is_a?(Mergeable)
+        # Merge it
+        hash[member] = self.send(member).merge(other.send(member))
+      elsif self.send(member) && self.send(member).is_a?(Hash)
+        hash[member] = Hash[other.send(member).map {
+          [_1, self.send(member)[_1] && self.send(member)[_1].is_a?(Mergeable) ? self.send(member)[_1].merge(_2) : _2]
+        }]
+      else
+        # Compute it
+        hash[member] = other.send(member)
+      end
+    end
+    self.class.new(**hash)
+  end
+
+  # Marks some attributes as expensive.
+  def expensive *attrs
+    @@expensive ||= Set.new
+    attrs.each {@@expensive << _1}
+    self
+  end
+
+  # Materializes this object.
+  def materialize!
+    self.members.each do |name|
+      member = self.send(name)
+      if member.respond_to?(:materialize!)
+        member.materialize!
+      end
+      self[name] = member
+    end
+    self
+  end
+end
+
+module Versionable
+  # Parses the version.
+  def parsed_version
+    @version ||= Gem::Version.create(self.version.partition('-').first)
+  end
+
+  # Drops the last component of the version for chunking.
+  def major_version
+    @major_version ||= Gem::Version.create(self.parsed_version.canonical_segments[..-2].join('.'))
+  end
+
+  # Compares the major version.
+  def =~ other
+    self.major_version == other.major_version
+  end
+
+  # Negation of the above.
+  def !~ other
+    !(self =~ other)
+  end
+
+  # Compares two versions.
+  def <=> other
+    other.parsed_version <=> self.parsed_version
+  end
+end
+
+class DFUrl < Struct.new(:url, :output_hash, keyword_init: true)
+  include Mergeable
+  extend Mergeable
+
+  expensive :output_hash
+
+  # Converts this DFUrl to a hash.
+  def to_h
+    {
+      url: self.url,
+      outputHash: self.output_hash
+    }
+  end
+
+  # Returns or computes the output hash.
+  def output_hash
+    return super if super
+    self.output_hash = `nix-prefetch-url #{Shellwords.escape(self.url.to_s)} | xargs nix-hash --to-sri --type sha256`.strip
+    super
+  end
+
+  # Converts this DFUrl from a hash.
+  # +hash+:: The hash
+  def self.from_hash hash
+    DFUrl.new(
+      url: hash.fetch(:url),
+      output_hash: hash[:outputHash]
+    )
+  end
+end
+
+class DFGithub < Struct.new(:url, :revision, :output_hash, :ref_type, keyword_init: true)
+  include Mergeable
+  extend Mergeable
+
+  expensive :output_hash
+
+  # Converts this DFGithub to a hash.
+  def to_h
+    {
+      url: self.url,
+      revision: self.revision,
+      outputHash: self.output_hash
+    }.tap { _1[:refType] = self.ref_type if self.ref_type }
+  end
+
+  # Returns or computes the output hash.
+  def output_hash
+    return super if super
+    url = URI.parse(self.url.to_s)
+    if ENV['GH_TOKEN']
+      url.userinfo = ENV['GH_TOKEN']
+    end
+    self.output_hash = JSON.parse(`nix-prefetch-git --no-deepClone --fetch-submodules #{Shellwords.escape(url.to_s)} #{Shellwords.escape(self.revision.to_s)}`, symbolize_names: true).fetch(:hash)
+    super
+  end
+
+  # Converts a hash to a DFGithub.
+  # +hash+:: The hash
+  def self.from_hash hash
+    DFGithub.new(
+      url: hash.fetch(:url),
+      revision: hash.fetch(:revision),
+      output_hash: hash[:outputHash],
+      ref_type: hash[:refType]
+    )
+  end
+end
+
+class DFVersion < Struct.new(:version, :urls, keyword_init: true)
+  include Mergeable
+  extend Mergeable
+  include Versionable
+
+  # Converts a DFVersion to a hash.
+  def to_h
+    {
+      version: self.version,
+      urls: Hash[self.urls.map {
+        [_1, _2.to_h]
+      }]
+    }
+  end
+
+  # Converts a hash to a DFVersion.
+  # +hash+:: The hash
+  def self.from_hash hash
+    DFVersion.new(
+      version: hash.fetch(:version),
+      urls: Hash[hash.fetch(:urls).map {
+        [_1, DFUrl.from_hash(_2)]
+      }]
+    )
+  end
+
+  # Converts an HTML node to a DFVersion.
+  # +base+:: The base URL for DF downloads.
+  # +node+:: The HTML node
+  def self.from_node base, node
+    match = node.text.match(/DF\s+(\d+\.\d+(?:\.\d+)?)/)
+    if match
+      systems = {}
+      node.css('a').each do |a|
+        case a['href']
+        when /osx\.tar/ then systems[:darwin] = DFUrl.new(url: URI.join(base, a['href']).to_s)
+        when /linux\.tar/ then systems[:linux] = DFUrl.new(url: URI.join(base, a['href']).to_s)
+        end
+      end
+
+      if systems.empty?
+        nil
+      else
+        DFVersion.new(version: match[1], urls: systems)
+      end
+    else
+      nil
+    end
+  end
+
+  # Returns all DFVersions from the download page.
+  # +cutoff+:: The minimum version
+  def self.all cutoff:
+    cutoff = Gem::Version.create(cutoff)
+
+    base = 'https://www.bay12games.com/dwarves/'
+    res = get URI.join(base, 'older_versions.html')
+    parsed = Nokogiri::HTML(res)
+
+    # Figure out which versions we care about.
+    parsed.css('p.menu').map {DFVersion.from_node(base, _1)}.select {
+      _1 && _1.parsed_version >= cutoff
+    }.sort.chunk {
+      _1.major_version
+    }.map {|*, versions|
+      versions.max_by {_1.parsed_version}
+    }.to_a
+  end
+end
+
+class DFHackVersion < Struct.new(:version, :git, :xml_rev, keyword_init: true)
+  include Mergeable
+  extend Mergeable
+  include Versionable
+
+  expensive :xml_rev
+
+  # Returns the download URL.
+  def git
+    return super if super
+    self.git = DFGithub.new(
+      url: "https://github.com/DFHack/dfhack.git",
+      revision: self.version
+    )
+    super
+  end
+
+  # Converts this DFHackVersion to a hash.
+  def to_h
+    {
+      version: self.version,
+      git: self.git.to_h,
+      xmlRev: self.xml_rev,
+    }
+  end
+
+  # Returns the revision number in the version. Defaults to 0.
+  def rev
+    return @rev if @rev
+    rev = self.version.match(/-r([\d\.]+)\z/)
+    @rev = rev[1].to_f if rev
+    @rev ||= 0
+    @rev
+  end
+
+  # Returns the XML revision, fetching it if necessary.
+  def xml_rev
+    return super if super
+    url = "repos/dfhack/dfhack/contents/library/xml?ref=#{URI.encode_uri_component(self.git.revision)}"
+    body = get_gh url
+    self.xml_rev = body.fetch(:sha)
+    super
+  end
+
+  # Compares two DFHack versions.
+  # +other+:: the other dfhack version
+  def <=> other
+    ret = super
+    ret = other.rev <=> self.rev if ret == 0
+    ret
+  end
+
+  # Returns a version from a hash.
+  # +hash+:: the hash
+  def self.from_hash hash
+    DFHackVersion.new(
+      version: hash.fetch(:version),
+      git: DFGithub.from_hash(hash.fetch(:git)),
+      xml_rev: hash[:xmlRev]
+    )
+  end
+
+  # Returns a release from a github object.
+  # +github_obj+:: The github object. Returns null for prereleases.
+  def self.from_github github_obj
+    if github_obj.fetch(:prerelease)
+      return nil
+    end
+    version = github_obj.fetch(:tag_name)
+    DFHackVersion.new(version: version)
+  end
+
+  # Returns all dfhack versions.
+  # +cutoff+:: The cutoff version.
+  def self.all cutoff:
+    cutoff = Gem::Version.create(cutoff)
+    ret = {}
+    (1..).each do |page|
+      url = "repos/dfhack/dfhack/releases?per_page=100&page=#{page}"
+      releases = get_gh url
+
+      releases.each do |release|
+        release = DFHackVersion.from_github(release)
+        if release && release.parsed_version >= cutoff
+          ret[release.major_version] ||= {}
+          ret[release.major_version][release.parsed_version] ||= []
+          ret[release.major_version][release.parsed_version] << release
+        end
+      end
+
+      break if releases.length < 1
+    end
+
+    ret.each do |_, dfhack_major_versions|
+      dfhack_major_versions.each do |_, dfhack_minor_versions|
+        dfhack_minor_versions.sort!
+      end
+    end
+
+    ret
+  end
+end
+
+class DFWithHackVersion < Struct.new(:df, :hack, keyword_init: true)
+  include Mergeable
+  extend Mergeable
+
+  # Converts this DFWithHackVersion to a hash.
+  def to_h
+    {
+      df: self.df.to_h,
+      hack: self.hack.to_h
+    }
+  end
+
+  # Converts a hash to a DFWithHackVersion.
+  # +hash+:: the hash to convert
+  def self.from_hash hash
+    DFWithHackVersion.new(
+      df: DFVersion.from_hash(hash.fetch(:df)),
+      hack: DFHackVersion.from_hash(hash.fetch(:hack))
+    )
+  end
+end
+
+class DFWithHackVersions < Struct.new(:latest, :versions, keyword_init: true)
+  include Mergeable
+  extend Mergeable
+
+  # Initializes this DFWithHackVersions.
+  def initialize *args, **kw
+    super *args, **kw
+    self.latest ||= {}
+    self.versions ||= {}
+  end
+
+  # Converts this DFWithHackVersions to a hash.
+  def to_h
+    {
+      latest: self.latest,
+      versions: Hash[self.versions.map {
+        [_1.to_s, _2.to_h]
+      }]
+    }
+  end
+
+  # Loads this DFWithHackVersions.
+  # +cutoff+:: The minimum version to load.
+  def load! cutoff:
+    df_versions = DFVersion.all(cutoff: cutoff)
+    dfhack_versions = DFHackVersion.all(cutoff: cutoff)
+
+    df_versions.each do |df_version|
+      latest_dfhack_version = nil
+      corresponding_dfhack_versions = dfhack_versions.dig(df_version.major_version, df_version.parsed_version)
+      if corresponding_dfhack_versions
+        latest_dfhack_version = corresponding_dfhack_versions.first
+      end
+
+      if latest_dfhack_version
+        df_version.urls.each do |platform, url|
+          if !self.latest[platform] || df_version.parsed_version > Gem::Version.create(self.latest[platform])
+            self.latest[platform] = df_version.version
+          end
+        end
+        self.versions[df_version.version] = DFWithHackVersion.new(df: df_version, hack: latest_dfhack_version)
+      end
+    end
+
+    self.materialize!
+    self
+  end
+
+  # Converts a hash to a DFWithHackVersions.
+  # +hash+:: The hash
+  def self.from_hash hash
+    DFWithHackVersions.new(
+      latest: hash.fetch(:latest),
+      versions: Hash[hash.fetch(:versions).map {
+        [_1.to_s, DFWithHackVersion.from_hash(_2)]
+      }]
+    )
+  end
+end
+
+class Therapist < Struct.new(:version, :max_df_version, :git, keyword_init: true)
+  include Mergeable
+  extend Mergeable
+  include Versionable
+
+  expensive :max_df_version
+
+  # Converts this Therapist instance to a hash.
+  def to_h
+    {
+      version: self.version,
+      maxDfVersion: self.max_df_version,
+      git: self.git.to_h
+    }
+  end
+
+  # Returns the max supported DF version.
+  def max_df_version
+    return super if super
+    url = "repos/Dwarf-Therapist/Dwarf-Therapist/contents/share/memory_layouts/linux?ref=#{URI.encode_uri_component(self.git.revision)}"
+    body = get_gh url
+
+    # Figure out the max supported memory layout.
+    max_version = nil
+    max_version_str = nil
+    body.each do |item|
+      name = item[:name] || ""
+      match = name.match(/\Av(?:0\.)?(\d+\.\d+)-classic_linux\d*\.ini/)
+      if match
+        version = Gem::Version.create(match[1])
+        if !max_version || version > max_version
+          max_version = version
+          max_version_str = match[1]
+        end
+      end
+    end
+
+    self.max_df_version = max_version_str
+
+    super
+  end
+
+  # Returns a Github URL.
+  def git
+    return super if super
+    self.git = DFGithub.new(
+      url: "https://github.com/Dwarf-Therapist/Dwarf-Therapist.git",
+      revision: 'v' + self.version
+    )
+    super
+  end
+
+  # Loads this therapist instance from Github.
+  def load!
+    latest = self.class.latest
+    self.version = latest.version
+    self.max_df_version = latest.max_df_version
+    self.git = latest.git
+    self.materialize!
+    self
+  end
+
+  # Loads a hash into this Therapist instance.
+  # +hash+: the hash
+  def self.from_hash hash
+    Therapist.new(
+      version: hash.fetch(:version),
+      max_df_version: hash[:maxDfVersion],
+      git: DFGithub.from_hash(hash.fetch(:git))
+    )
+  end
+
+  # Returns a release from a github object.
+  # +github_obj+:: The github object. Returns null for prereleases.
+  def self.from_github github_obj
+    if github_obj.fetch(:prerelease)
+      return nil
+    end
+
+    version = github_obj.fetch(:tag_name)
+    match = version.match(/\Av([\d\.]+)\z/)
+    if match
+      Therapist.new(version: match[1])
+    else
+      nil
+    end
+  end
+
+  # Returns the latest Therapist version.
+  def self.latest
+    url = "repos/Dwarf-Therapist/Dwarf-Therapist/releases"
+    releases = get_gh url
+
+    releases.each do |release|
+      release = Therapist.from_github(release)
+      if release
+        return release
+      end
+    end
+
+    nil
+  end
+end
+
+class DFLock < Struct.new(:game, :therapist, keyword_init: true)
+  include Mergeable
+  extend Mergeable
+
+  # Initializes this DFLock.
+  def initialize *args, **kw
+    super *args, **kw
+    self.game ||= DFWithHackVersions.new
+    self.therapist ||= Therapist.new
+  end
+
+  # Converts this DFLock to a hash.
+  def to_h
+    {
+      game: self.game.to_h,
+      therapist: self.therapist.to_h
+    }
+  end
+
+  # Returns an array containing all versions.
+  def all_versions
+    [self.game.versions.keys.lazy.map {"DF #{_1}"}.first] + ["DT #{self.therapist.version}"]
+  end
+
+  # Loads this DFLock.
+  # +cutoff+:: The minimum DF version to load.
+  def load! cutoff:
+    self.game.load! cutoff: cutoff
+    self.therapist.load!
+  end
+
+  # Converts a hash to a DFLock.
+  # +hash+:: The hash
+  def self.from_hash hash
+    DFLock.new(
+      game: DFWithHackVersions.from_hash(hash.fetch(:game)),
+      therapist: Therapist.from_hash(hash.fetch(:therapist))
+    )
+  end
+end
+
+# 0.43 and below has a broken dfhack.
+new_df_lock = DFLock.new
+new_df_lock.load! cutoff: '0.44'
+
+# DF 0.47.05 needs the maintained r9 branch rather than the upstream r8 tag.
+new_df_lock.game.versions.fetch('0.47.05').hack = DFHackVersion.new(
+  version: '0.47.05-r9',
+  git: DFGithub.new(
+    url: 'https://github.com/cizra/dfhack.git',
+    revision: 'd61235c5ad8f9de506c9f68f54680b1bbd3b7a96',
+    output_hash: 'sha256-StyOYmBw1EenxyuiPvn+eU/o3YHAvguVXaScU4Fh75M=',
+    ref_type: 'rev'
+  ),
+  xml_rev: '172b218857ef6b02cb9106d72052392f521bcc8f'
+)
+
+df_lock_file = File.join(__dir__, 'df.lock.json')
+df_lock, df_lock_json = if File.file?(df_lock_file)
+                          json = JSON.parse(File.read(df_lock_file), symbolize_names: true)
+                          [DFLock.from_hash(json), json]
+                        else
+                          [DFLock.new, {}]
+                        end
+
+new_df_lock_json = df_lock.merge(new_df_lock).to_h
+json = JSON.pretty_generate(new_df_lock_json)
+json << "\n"
+STDERR.puts json
+File.write(df_lock_file, json)
+
+# See if there were any changes.
+changed_paths = []
+if normalize_keys(df_lock_json) != normalize_keys(new_df_lock_json)
+  all_old_versions = df_lock.all_versions
+  all_new_versions = new_df_lock.all_versions
+  just_old_versions = all_old_versions - all_new_versions
+  just_new_versions = all_new_versions - all_old_versions
+  changes = just_old_versions.zip(just_new_versions)
+
+  template = ERB.new(<<-EOF, trim_mode: '<>-')
+dwarf-fortress-packages: <%= changes.map {|old, new| '%s -> %s' % [old, new]}.join('; ') %>
+
+Performed the following automatic DF updates:
+
+<% changes.each do |old, new| %>
+- <%= old -%> -> <%= new -%>
+<% end %>
+EOF
+
+  changed_paths << {
+    attrPath: 'dwarf-fortress-packages',
+    oldVersion: just_old_versions.join('; '),
+    newVersion: just_new_versions.join('; '),
+    files: [
+      File.realpath(df_lock_file)
+    ],
+    commitMessage: template.result(binding)
+  }
+end
+
+STDOUT.puts JSON.pretty_generate(changed_paths)
diff --git a/pkgs/by-name/dw/dwarf-fortress/wrapper/default.nix b/pkgs/by-name/dw/dwarf-fortress/wrapper/default.nix
new file mode 100644
index 000000000000..e7b7e655730d
--- /dev/null
+++ b/pkgs/by-name/dw/dwarf-fortress/wrapper/default.nix
@@ -0,0 +1,305 @@
+{
+  stdenv,
+  lib,
+  buildEnv,
+  replaceVars,
+  makeWrapper,
+  runCommand,
+  coreutils,
+  gawk,
+  dwarf-fortress,
+  dwarf-therapist,
+  SDL2_mixer,
+  enableDFHack ? false,
+  dfhack,
+  enableSoundSense ? false,
+  soundSense,
+  jre,
+  expect,
+  xvfb-run,
+  writeText,
+  enableStoneSense ? enableDFHack,
+  enableTWBT ? false,
+  twbt,
+  themes ? { },
+  theme ? null,
+  extraPackages ? [ ],
+  # General config options:
+  enableIntro ? true,
+  enableTruetype ? null, # defaults to 24, see init.txt
+  enableFPS ? false,
+  enableTextMode ? false,
+  enableSound ? true,
+  # An attribute set of settings to override in data/init/*.txt.
+  # For example, `init.FOO = true;` is translated to `[FOO:YES]` in init.txt
+  settings ? { },
+  # TODO world-gen.txt, interface.txt require special logic
+}:
+
+let
+  dfhack' = dfhack.override {
+    inherit enableStoneSense;
+  };
+
+  isAtLeast50 = dwarf-fortress.baseVersion >= 50;
+
+  # If TWBT is null or the dfVersion is wrong, it isn't supported (for example, on version 50).
+  enableTWBT' = enableTWBT && twbt != null && (twbt.dfVersion or null) == dwarf-fortress.version;
+
+  ptheme = if builtins.isString theme then builtins.getAttr theme themes else theme;
+
+  baseEnv = buildEnv {
+    name = "dwarf-fortress-base-env-${dwarf-fortress.dfVersion}";
+
+    # These are in inverse order for first packages to override the next ones.
+    paths =
+      extraPackages
+      ++ lib.optional (theme != null) ptheme
+      ++ lib.optional enableDFHack dfhack'
+      ++ lib.optional enableSoundSense soundSense
+      ++ lib.optionals enableTWBT' [
+        twbt.lib
+        twbt.art
+      ]
+      ++ [ dwarf-fortress ];
+
+    ignoreCollisions = true;
+  };
+
+  settings' = lib.recursiveUpdate {
+    init = {
+      PRINT_MODE =
+        if enableTextMode then
+          "TEXT"
+        else if enableTWBT' then
+          "TWBT"
+        else if stdenv.hostPlatform.isDarwin then
+          "STANDARD" # https://www.bay12games.com/dwarves/mantisbt/view.php?id=11680
+        else
+          null;
+      INTRO = enableIntro;
+      TRUETYPE = enableTruetype;
+      FPS = enableFPS;
+      SOUND = enableSound;
+    };
+  } settings;
+
+  forEach = attrs: f: lib.concatStrings (lib.mapAttrsToList f attrs);
+
+  toTxt =
+    v:
+    if lib.isBool v then
+      if v then "YES" else "NO"
+    else if lib.isInt v then
+      toString v
+    else if lib.isString v then
+      v
+    else
+      throw "dwarf-fortress: unsupported configuration value ${toString v}";
+
+  config =
+    runCommand "dwarf-fortress-config"
+      {
+        nativeBuildInputs = [
+          gawk
+          makeWrapper
+        ];
+      }
+      (
+        ''
+          mkdir -p $out/data/init
+
+          edit_setting() {
+            v=''${v//'&'/'\&'}
+            if [ -f "$out/$file" ]; then
+              if ! gawk -i inplace -v RS='\r?\n' '
+                { n += sub("\\[" ENVIRON["k"] ":[^]]*\\]", "[" ENVIRON["k"] ":" ENVIRON["v"] "]"); print }
+                END { exit(!n) }
+              ' "$out/$file"; then
+                echo "error: no setting named '$k' in $out/$file" >&2
+                exit 1
+              fi
+            else
+              echo "warning: no file $out/$file; cannot edit" >&2
+            fi
+          }
+        ''
+        + forEach settings' (
+          file: kv:
+          ''
+            file=data/init/${lib.escapeShellArg file}.txt
+            if [ -f "${baseEnv}/$file" ]; then
+              cp "${baseEnv}/$file" "$out/$file"
+            else
+              echo "warning: no file ${baseEnv}/$file; cannot copy" >&2
+            fi
+          ''
+          + forEach kv (
+            k: v:
+            lib.optionalString (v != null) ''
+              export k=${lib.escapeShellArg k} v=${lib.escapeShellArg (toTxt v)}
+              edit_setting
+            ''
+          )
+        )
+        + lib.optionalString enableDFHack ''
+          mkdir -p $out/hack
+
+          # Patch the MD5
+          orig_md5=$(< "${dwarf-fortress}/hash.md5.orig")
+          patched_md5=$(< "${dwarf-fortress}/hash.md5")
+          input_file="${dfhack'}/hack/symbols.xml"
+          output_file="$out/hack/symbols.xml"
+
+          echo "[DFHack Wrapper] Fixing Dwarf Fortress MD5:"
+          echo "  Input:   $input_file"
+          echo "  Search:  $orig_md5"
+          echo "  Output:  $output_file"
+          echo "  Replace: $patched_md5"
+
+          substitute "$input_file" "$output_file" --replace-fail "$orig_md5" "$patched_md5"
+        ''
+      );
+
+  # This is a separate environment because the config files to modify may come
+  # from any of the paths in baseEnv.
+  env = buildEnv {
+    name = "dwarf-fortress-env-${dwarf-fortress.dfVersion}";
+    paths = [
+      config
+      baseEnv
+    ];
+    ignoreCollisions = true;
+  };
+in
+
+lib.throwIf (enableTWBT' && !enableDFHack) "dwarf-fortress: TWBT requires DFHack to be enabled"
+  lib.throwIf
+  (enableStoneSense && !enableDFHack)
+  "dwarf-fortress: StoneSense requires DFHack to be enabled"
+  lib.throwIf
+  (enableTextMode && enableTWBT')
+  "dwarf-fortress: text mode and TWBT are mutually exclusive"
+
+  stdenv.mkDerivation
+  {
+    pname = "dwarf-fortress";
+    version = dwarf-fortress.dfVersion;
+
+    dfInit = replaceVars ./dwarf-fortress-init.in {
+      inherit env;
+      stdenv_shell = "${stdenv.shell}";
+      cp = "${coreutils}/bin/cp";
+      rm = "${coreutils}/bin/rm";
+      ln = "${coreutils}/bin/ln";
+      cat = "${coreutils}/bin/cat";
+      mkdir = "${coreutils}/bin/mkdir";
+      printf = "${coreutils}/bin/printf";
+      uname = "${coreutils}/bin/uname";
+      SDL2_mixer = "${SDL2_mixer}/lib/libSDL2_mixer.so";
+    };
+
+    runDF = ./dwarf-fortress.in;
+    runSoundSense = ./soundSense.in;
+
+    passthru = {
+      inherit
+        dwarf-fortress
+        dwarf-therapist
+        twbt
+        env
+        ;
+      dfhack = dfhack';
+    };
+
+    dontUnpack = true;
+    dontBuild = true;
+    preferLocalBuild = true;
+    installPhase = ''
+      mkdir -p $out/bin
+
+      substitute $runDF $out/bin/dwarf-fortress \
+        --subst-var-by stdenv_shell ${stdenv.shell} \
+        --subst-var-by dfExe ${dwarf-fortress.exe} \
+        --subst-var dfInit
+      chmod 755 $out/bin/dwarf-fortress
+    ''
+    + lib.optionalString enableDFHack ''
+      substitute $runDF $out/bin/dfhack \
+        --subst-var-by stdenv_shell ${stdenv.shell} \
+        --subst-var-by dfExe dfhack \
+        --subst-var dfInit
+      chmod 755 $out/bin/dfhack
+    ''
+    + lib.optionalString enableSoundSense ''
+      substitute $runSoundSense $out/bin/soundsense \
+        --subst-var-by stdenv_shell ${stdenv.shell} \
+        --subst-var-by jre ${jre} \
+        --subst-var dfInit
+      chmod 755 $out/bin/soundsense
+    '';
+
+    doInstallCheck = stdenv.hostPlatform.isLinux;
+    nativeInstallCheckInputs = lib.optionals stdenv.hostPlatform.isLinux [
+      expect
+      xvfb-run
+    ];
+
+    installCheckPhase =
+      let
+        commonExpectStatements = ''
+          expect "Loading bindings from data/init/interface.txt"
+        '';
+        dfHackExpectScript = writeText "dfhack-test.exp" (
+          ''
+            spawn env NIXPKGS_DF_OPTS=debug xvfb-run $env(out)/bin/dfhack
+          ''
+          + commonExpectStatements
+          + ''
+            expect "DFHack is ready. Have a nice day!"
+            expect "DFHack version ${dfhack'.version}"
+            expect "\[DFHack\]#"
+            send -- "lua print(os.getenv('out'))\r"
+            expect "$env(out)"
+            # Don't send 'die' here; just exit. Some versions of dfhack crash on exit.
+            exit 0
+          ''
+        );
+        vanillaExpectScript =
+          fmod:
+          writeText "vanilla-test.exp" (
+            ''
+              spawn env NIXPKGS_DF_OPTS=debug,${lib.optionalString fmod "fmod"} xvfb-run $env(out)/bin/dwarf-fortress
+            ''
+            + commonExpectStatements
+            + ''
+              exit 0
+            ''
+          );
+      in
+      ''
+        export HOME="$(mktemp -dt dwarf-fortress.XXXXXX)"
+      ''
+      + lib.optionalString enableDFHack ''
+        expect ${dfHackExpectScript} | tr -d '\r'
+        df_home="$(find ~ -name "df_*" | head -n1)"
+        test -f "$df_home/dfhack"
+      ''
+      + lib.optionalString isAtLeast50 ''
+        expect ${vanillaExpectScript true} | tr -d '\r'
+        df_home="$(find ~ -name "df_*" | head -n1)"
+        test ! -f "$df_home/dfhack"
+        test -f "$df_home/libfmod_plugin.so"
+      ''
+      + ''
+        expect ${vanillaExpectScript false} | tr -d '\r'
+        df_home="$(find ~ -name "df_*" | head -n1)"
+        test ! -f "$df_home/dfhack"
+        test ! -f "$df_home/libfmod_plugin.so"
+      ''
+      + ''
+        test -d "$df_home/data"
+      '';
+
+    inherit (dwarf-fortress) meta;
+  }
diff --git a/pkgs/by-name/dw/dwarf-fortress/wrapper/dwarf-fortress-init.in b/pkgs/by-name/dw/dwarf-fortress/wrapper/dwarf-fortress-init.in
new file mode 100644
index 000000000000..278186a02949
--- /dev/null
+++ b/pkgs/by-name/dw/dwarf-fortress/wrapper/dwarf-fortress-init.in
@@ -0,0 +1,192 @@
+#!@stdenv_shell@ -e
+set -euo pipefail
+shopt -s extglob
+
+export NIXPKGS_DF_ENV="@env@"
+
+### BEGIN: Default DF options
+declare -A _NIXPKGS_DF_OPTS
+_NIXPKGS_DF_OPTS[fmod]=0    # Don't use fmod by default.
+_NIXPKGS_DF_OPTS[debug]=0   # No debugging output by default.
+### END: Default DF options
+
+# Read NIXPKGS_DF_OPTS.
+if [[ ! -v NIXPKGS_DF_OPTS ]]; then
+  NIXPKGS_DF_OPTS=''
+fi
+IFS=',' read -ra options <<< "$NIXPKGS_DF_OPTS"
+for option in ${options[@]+"${options[@]}"}; do
+  key="${option%=*}"
+  value="${option##*=}"
+  if [ -n "$key" ]; then
+    if [ -z "$value" ] || [ "$key" == "$value" ]; then
+      value=1
+    fi
+    _NIXPKGS_DF_OPTS["$key"]="$value"
+  fi
+done
+
+# Rebuild the canonical option string from the read options.
+NIXPKGS_DF_OPTS=''
+for key in "${!_NIXPKGS_DF_OPTS[@]}"; do
+  value="${_NIXPKGS_DF_OPTS["${key}"]}"
+  NIXPKGS_DF_OPTS="$NIXPKGS_DF_OPTS$key=$value,"
+done
+NIXPKGS_DF_OPTS="${NIXPKGS_DF_OPTS%,}"
+
+# Echoes a log.
+# $@: log messages
+log() {
+  for msg in "$@"; do
+    echo "[nixpkgs] $msg" >&2
+  done
+}
+
+# Echoes a log if NIXPKGS_DF_OPTS includes debug.
+# $@: log messages
+debug() {
+  if [ "${_NIXPKGS_DF_OPTS[debug]}" -ne 0 ]; then
+    log "$@"
+  fi
+}
+
+# Updates a path in $NIXPKGS_DF_HOME from $NIXPKGS_DF_ENV.
+# $1: The environment path.
+update_path() {
+  local path="$1"
+  local orig="$NIXPKGS_DF_ENV/$path"
+  local final="$NIXPKGS_DF_HOME/$path"
+
+  # If user has replaced these data directories, let them stay.
+  @mkdir@ -p "$(dirname -- "$final")"
+  if [ ! -e "$final" ] || [ -L "$final" ]; then
+    debug "Linking: $final -> $orig"
+    @rm@ -f "$final"
+    @ln@ -s "$orig" "$final"
+  else
+    debug "Not updating: $final"
+  fi
+}
+
+# Cleans up a path in $NIXPKGS_DF_HOME that may or may not be in $NIXPKGS_DF_ENV.
+# $1: The environment path.
+cleanup_path() {
+  local path="$1"
+  local final="$NIXPKGS_DF_HOME/$path"
+
+  # Let them stay if not a link.
+  if [ ! -e "$final" ] || [ -L "$final" ]; then
+    debug "Cleaning up: $final"
+    @rm@ -f "$final"
+  else
+    debug "Not cleaning: $final"
+  fi
+}
+
+# Force copies a path in $NIXPKGS_DF_HOME that may or may not be in $NIXPKGS_DF_ENV.
+# $1: The environment path.
+forcecopy_path() {
+  local path="$1"
+
+  if [ -z "$NIXPKGS_DF_ENV" ] || [ -z "$path" ]; then
+    # Avoid producing "/" for any `rm -rf`
+    return
+  fi
+
+  local orig="$NIXPKGS_DF_ENV/$path"
+  local final="$NIXPKGS_DF_HOME/$path"
+
+  if [ -e "$orig" ]; then
+    debug "Force copying: $orig -> $final"
+    @mkdir@ -p "$(dirname -- "$final")"
+    @rm@ -rf "$final"
+    @cp@ -rL --no-preserve=all "$orig" "$final"
+  else
+    debug "Removing: $final"
+    @rm@ -rf "$final"
+  fi
+}
+
+# Runs the final executable. Expects NIXPKGS_DF_HOME and NIXPKGS_DF_EXE to be set.
+go() {
+  cd "$NIXPKGS_DF_HOME"
+  debug "Executing: $NIXPKGS_DF_HOME/$NIXPKGS_DF_EXE"
+
+  # Only mess with the library paths if we're starting Dwarf Fortress (not Soundsense).
+  if [ "$NIXPKGS_DF_GAME" -eq 1 ]; then
+    # Handle library paths on Darwin.
+    if [ "$NIXPKGS_DF_PLATFORM" == df_osx ]; then
+      if [ "${NIXPKGS_DF_PLATFORM_REV%%.*}" -ge 11 ]; then
+        export DYLD_LIBRARY_PATH="$NIXPKGS_DF_ENV/libs"
+        export DYLD_FRAMEWORK_PATH="$NIXPKGS_DF_ENV/libs"
+      else
+        export DYLD_FALLBACK_LIBRARY_PATH="$NIXPKGS_DF_ENV/libs"
+        export DYLD_FALLBACK_FRAMEWORK_PATH="$NIXPKGS_DF_ENV/libs"
+      fi
+    fi
+
+    if [ "$NIXPKGS_DF_PLATFORM" == df_linux ]; then
+      # We have to preload the audio plugin for audio to work. See Nix Pill #12 for this pattern:
+      # https://nixos.org/guides/nix-pills/12-inputs-design-pattern.html
+      if [ "${_NIXPKGS_DF_OPTS[fmod]}" -eq 0 ] && [ -f "$NIXPKGS_DF_HOME/libfmod.so.13" ]; then
+        export LD_PRELOAD="$NIXPKGS_DF_HOME/libfmod.so.13${LD_PRELOAD:+:}${LD_PRELOAD:-}"
+      else
+        export LD_PRELOAD="@SDL2_mixer@${LD_PRELOAD:+:}${LD_PRELOAD:-}"
+      fi
+    fi
+  fi
+
+  # If we make it past here, we want to log.
+  # shellcheck disable=SC2093
+  exec -a "$NIXPKGS_DF_EXE" "$NIXPKGS_DF_HOME/$NIXPKGS_DF_EXE" "$@"
+  log "Execution of $NIXPKGS_DF_HOME/$NIXPKGS_DF_EXE failed!"
+  exit 1
+}
+
+# Figure out the Dwarf Fortress directory (df_linux or df_osx).
+os_name="$(@uname@)"
+if [ "$os_name" == Linux ]; then
+  export NIXPKGS_DF_PLATFORM="df_linux"
+elif [ "$os_name" == Darwin ]; then
+  export NIXPKGS_DF_PLATFORM="df_osx"
+else
+  log "Unknown platform: $os_name"
+  exit 1
+fi
+export NIXPKGS_DF_PLATFORM_REV="$(@uname@ -r)"
+
+if [[ -v DF_DIR ]] && [ -n "$DF_DIR" ] && { [[ ! -v NIXPKGS_DF_HOME ]] || [ -z "$NIXPKGS_DF_HOME" ]; }; then
+  # Compatibility for users that were using DF_DIR, since the dfhack script clobbers this variable.
+  export NIXPKGS_DF_HOME="$DF_DIR"
+fi
+
+if [[ ! -v NIXPKGS_DF_HOME ]] || [ -z "$NIXPKGS_DF_HOME" ]; then
+  export NIXPKGS_DF_HOME="${XDG_DATA_HOME:-$HOME/.local/share}/$NIXPKGS_DF_PLATFORM"
+fi
+
+# Compatibility.
+export DF_DIR="$NIXPKGS_DF_HOME"
+
+@mkdir@ -p "$NIXPKGS_DF_HOME"
+
+@cat@ <<EOF >&2
+/------------------------------------------------------------------------------\\
+| Hello from the nixpkgs Dwarf Fortress wrapper!                               |
+|                                                                              |
+| Using the following Dwarf Fortress overlay directory as NIXPKGS_DF_HOME:     |
+| $(@printf@ '% -76s' "$NIXPKGS_DF_HOME") |
+|                                                                              |
+| If you make any changes in it, don't forget to clean it when updating the    |
+| game version! We detect changes if data directories are symbolic links.      |
+|                                                                              |
+| Even though we do our best on our own, this script may miss some. Submit a   |
+| pull request if there are any that become a problem.                         |
+|                                                                              |
+| We started with the following nixpkgs launch options as NIXPKGS_DF_OPTS:     |
+| $(@printf@ '% -76s' "$NIXPKGS_DF_OPTS") |
+|                                                                              |
+| If you want to try fmod over SDL_mixer, set NIXPKGS_DF_OPTS=fmod.            |
+\\------------------------------------------------------------------------------/
+EOF
+
+cd "$NIXPKGS_DF_ENV"
diff --git a/pkgs/by-name/dw/dwarf-fortress/wrapper/dwarf-fortress.in b/pkgs/by-name/dw/dwarf-fortress/wrapper/dwarf-fortress.in
new file mode 100644
index 000000000000..fd94d84be373
--- /dev/null
+++ b/pkgs/by-name/dw/dwarf-fortress/wrapper/dwarf-fortress.in
@@ -0,0 +1,67 @@
+#!@stdenv_shell@ -e
+
+export NIXPKGS_DF_EXE="@dfExe@"
+export NIXPKGS_DF_GAME=1
+source @dfInit@
+
+# All potential important files in DF 50 and below.
+for path in dwarfort dwarfort.exe df *.so* libs raw data/init/* data/!(init|index|announcement); do
+  force_delete=0
+  if [[ "$path" == *fmod*.so* ]] && [ "${_NIXPKGS_DF_OPTS[fmod]}" -eq 0 ]; then
+    # Delete fmod plugins if we're using SDL_mixer.
+    force_delete=1
+  elif [[ "$path" == *mixer*.so* ]] && [ "${_NIXPKGS_DF_OPTS[fmod]}" -ne 0 ]; then
+    # Delete SDL_mixer plugins if we're using fmod.
+    force_delete=1
+  fi
+
+  if [ -e "$path" ] && [ "$force_delete" -eq 0 ]; then
+    update_path "$path"
+  else
+    cleanup_path "$path"
+  fi
+done
+
+# These need to be copied due to read only flags on older versions of DF.
+for path in index announcement help dipscript; do
+  forcecopy_path "data/$path"
+done
+
+# If we're switching back from dfhack to vanilla, cleanup all dfhack
+# links so Dwarf Fortress doesn't autoload its leftover libdfhooks.so.
+# Otherwise, populate them.
+dfhack_files=(
+  dfhack
+  dfhack-run
+  .dfhackrc
+  libdfhooks.so
+  dfhack-config/default
+  dfhack-config/init
+  dfhooks_*.ini
+  hack/*
+  stonesense/*
+  *.init *.init-example
+)
+
+# May be stale top-level libdfhooks_*.so symlinks in $NIXPKGS_DF_HOME, fix them
+shopt -s nullglob
+for stale in "$NIXPKGS_DF_HOME"/libdfhooks_*.so; do
+  dfhack_files+=( "${stale##*/}" )
+done
+shopt -u nullglob
+
+if [ "${NIXPKGS_DF_EXE##*/}" == dfhack ]; then
+  for i in "${dfhack_files[@]}"; do
+    if [ -e "$i" ]; then
+      update_path "$i"
+    else
+      cleanup_path "$i"
+    fi
+  done
+else
+  for i in "${dfhack_files[@]}"; do
+    cleanup_path "$i"
+  done
+fi
+
+go "$@"
diff --git a/pkgs/by-name/dw/dwarf-fortress/wrapper/soundSense.in b/pkgs/by-name/dw/dwarf-fortress/wrapper/soundSense.in
new file mode 100644
index 000000000000..09f74c71a4ea
--- /dev/null
+++ b/pkgs/by-name/dw/dwarf-fortress/wrapper/soundSense.in
@@ -0,0 +1,11 @@
+#!@stdenv_shell@ -e
+
+export NIXPKGS_DF_EXE="soundsense/soundSense.sh"
+export NIXPKGS_DF_GAME=0
+source @dfInit@
+
+for path in soundsense/*; do
+  update_path "$path"
+done
+
+JDK_JAVA_OPTIONS='--add-opens=java.xml/com.sun.org.apache.xerces.internal.parsers=ALL-UNNAMED' PATH="@jre@/bin:$PATH" go "$@"
diff --git a/pkgs/games/dwarf-fortress/README.md b/pkgs/games/dwarf-fortress/README.md
deleted file mode 100644
index 210e1f0d0e88..000000000000
--- a/pkgs/games/dwarf-fortress/README.md
+++ /dev/null
@@ -1,9 +0,0 @@
-# dwarf-fortress
-
-Maintainers, please read me!
-
-The policy for updates is currently keeping one major version of DF around since 0.44.
-See [Save Compatibility](https://dwarffortresswiki.org/index.php/Save_compatibility)
-on the DF wiki. Note that saves are backwards compatible, but not forwards-compatible.
-
-This policy has been in effect since Nixpkgs 25.05.
diff --git a/pkgs/games/dwarf-fortress/default.nix b/pkgs/games/dwarf-fortress/default.nix
deleted file mode 100644
index bb7a51df5710..000000000000
--- a/pkgs/games/dwarf-fortress/default.nix
+++ /dev/null
@@ -1,166 +0,0 @@
-{
-  stdenv,
-  stdenvNoCC,
-  gcc15Stdenv,
-  lib,
-  libsForQt5,
-  newScope,
-  perlPackages,
-}:
-
-# To whomever it may concern:
-#
-# This directory menaces with spikes of Nix code. It is terrifying.
-#
-# If this is your first time here, you should probably install the dwarf-fortress-full package,
-# for instance with:
-#
-# environment.systemPackages = [ pkgs.dwarf-fortress-packages.dwarf-fortress-full ];
-#
-# You can adjust its settings by using override, or compile your own package by
-# using the other packages here.
-#
-# For example, you can enable the FPS indicator, disable the intro, pick a
-# theme other than phoebus (the default for dwarf-fortress-full), _and_ use
-# an older version with something like:
-#
-# environment.systemPackages = [
-#   (pkgs.dwarf-fortress-packages.dwarf-fortress-full.override {
-#      dfVersion = "0.44.11";
-#      theme = "cla";
-#      enableIntro = false;
-#      enableFPS = true;
-#   })
-# ]
-#
-# Take a look at lazy-pack.nix to see all the other options.
-#
-# You will find the configuration files in ~/.local/share/df_linux/data/init. If
-# you un-symlink them and edit, then the scripts will avoid overwriting your
-# changes on later launches, but consider extending the wrapper with your
-# desired options instead.
-
-let
-  inherit (lib)
-    attrNames
-    getAttr
-    importJSON
-    listToAttrs
-    optionalAttrs
-    recurseIntoAttrs
-    replaceStrings
-    versionAtLeast
-    ;
-
-  callPackage = newScope self;
-
-  # The latest Dwarf Fortress version. Maintainers: when a new version comes
-  # out, ensure that (unfuck|dfhack|twbt) are all up to date before changing
-  # this. Note that unfuck and twbt are not required for 50.
-  latestVersion =
-    self.dfVersions.game.latest.${
-      if stdenv.hostPlatform.isLinux then
-        "linux"
-      else if stdenv.hostPlatform.isDarwin then
-        "darwin"
-      else
-        throw "Unsupported system"
-    };
-
-  # Converts a version to a package name.
-  versionToName = version: "dwarf-fortress_${replaceStrings [ "." ] [ "_" ] version}";
-
-  # A map of names to each Dwarf Fortress package we know about.
-  df-games = listToAttrs (
-    map (dfVersion: {
-      name = versionToName dfVersion;
-      value =
-        let
-          isAtLeast50 = versionAtLeast dfVersion "50.0";
-
-          dwarf-fortress-unfuck = optionalAttrs (!isAtLeast50 && stdenv.hostPlatform.isLinux) (
-            callPackage ./unfuck.nix { inherit dfVersion; }
-          );
-
-          dwarf-fortress = callPackage ./game.nix {
-            inherit dfVersion;
-            inherit dwarf-fortress-unfuck;
-          };
-
-          twbt = optionalAttrs (!isAtLeast50) (callPackage ./twbt { inherit dfVersion; });
-
-          dfhack = callPackage ./dfhack {
-            inherit (perlPackages) XMLLibXML XMLLibXSLT;
-            inherit dfVersion;
-            stdenv = gcc15Stdenv;
-          };
-
-          mkDfWrapper =
-            {
-              dwarf-fortress,
-              dfhack,
-              dwarf-therapist ? null,
-              ...
-            }@args:
-            callPackage ./wrapper (
-              {
-                inherit (self) themes;
-                inherit
-                  dwarf-fortress
-                  twbt
-                  dfhack
-                  dwarf-therapist
-                  ;
-              }
-              // args
-            );
-
-          dwarf-therapist = libsForQt5.callPackage ./dwarf-therapist/wrapper.nix {
-            inherit dwarf-fortress dfhack mkDfWrapper;
-            dwarf-therapist =
-              (libsForQt5.callPackage ./dwarf-therapist {
-                inherit (self) dfVersions;
-              }).override
-                (
-                  optionalAttrs (!isAtLeast50) {
-                    # 41.2.5 is the last version to support Dwarf Fortress 0.47.
-                    version = "41.2.5";
-                    maxDfVersion = "0.47.05";
-                    hash = "sha256-xfYBtnO1n6OcliVt07GsQ9alDJIfWdVhtuyWwuvXSZs=";
-                  }
-                );
-          };
-        in
-        mkDfWrapper { inherit dwarf-fortress dfhack dwarf-therapist; };
-    }) (attrNames self.dfVersions.game.versions)
-  );
-
-  self = rec {
-    dfVersions = importJSON ./df.lock.json;
-
-    # Aliases for the latest Dwarf Fortress and the selected Therapist install
-    dwarf-fortress = getAttr (versionToName latestVersion) df-games;
-    dwarf-therapist = dwarf-fortress.dwarf-therapist;
-    dwarf-fortress-original = dwarf-fortress.dwarf-fortress;
-
-    dwarf-fortress-full = callPackage ./lazy-pack.nix {
-      inherit df-games versionToName latestVersion;
-    };
-
-    soundSense = callPackage ./soundsense.nix { };
-
-    legends-browser = callPackage ./legends-browser { };
-
-    themes = recurseIntoAttrs (
-      callPackage ./themes {
-        stdenv = stdenvNoCC;
-      }
-    );
-
-    # Theme aliases
-    phoebus-theme = themes.phoebus;
-    cla-theme = themes.cla;
-  };
-
-in
-self // df-games
diff --git a/pkgs/games/dwarf-fortress/df.lock.json b/pkgs/games/dwarf-fortress/df.lock.json
deleted file mode 100644
index af9b1a77aad7..000000000000
--- a/pkgs/games/dwarf-fortress/df.lock.json
+++ /dev/null
@@ -1,148 +0,0 @@
-{
-  "game": {
-    "latest": {
-      "linux": "53.16",
-      "darwin": "0.47.05"
-    },
-    "versions": {
-      "53.16": {
-        "df": {
-          "version": "53.16",
-          "urls": {
-            "linux": {
-              "url": "https://www.bay12games.com/dwarves/df_53_16_linux.tar.bz2",
-              "outputHash": "sha256-L5wBNLJGXMy3BbjT4yLN/wffc3T/v6//6PmC8u9+fn0="
-            }
-          }
-        },
-        "hack": {
-          "version": "53.16-r1.1",
-          "git": {
-            "url": "https://github.com/DFHack/dfhack.git",
-            "revision": "53.16-r1.1",
-            "outputHash": "sha256-ex6//9ylounbyHVpgyDWLLCCibvu59NOXmpComn4cGg="
-          },
-          "xmlRev": "1dd01aad64219afa0578f1328cf15bd0c6006d5a"
-        }
-      },
-      "52.05": {
-        "df": {
-          "version": "52.05",
-          "urls": {
-            "linux": {
-              "url": "https://www.bay12games.com/dwarves/df_52_05_linux.tar.bz2",
-              "outputHash": "sha256-LPbkt9s/Lx/0tvN5bac6d0r7+nr4P+u3xmDNo+EXHkw="
-            }
-          }
-        },
-        "hack": {
-          "version": "52.05-r2",
-          "git": {
-            "url": "https://github.com/DFHack/dfhack.git",
-            "revision": "52.05-r2",
-            "outputHash": "sha256-wv/4sRAIkb90uStGJ6eMdd/cAMVX5Uqtoe0BR+CDy7s="
-          },
-          "xmlRev": "df0ec27701a2aeaa1ccfb81323f4be55b78e1c10"
-        }
-      },
-      "51.13": {
-        "df": {
-          "version": "51.13",
-          "urls": {
-            "linux": {
-              "url": "https://www.bay12games.com/dwarves/df_51_13_linux.tar.bz2",
-              "outputHash": "sha256-Fdb3QS+P0xL4/U0z6nZyMh78KVHDiu9TI3fF6saAw3I="
-            }
-          }
-        },
-        "hack": {
-          "version": "51.13-r1",
-          "git": {
-            "url": "https://github.com/DFHack/dfhack.git",
-            "revision": "51.13-r1",
-            "outputHash": "sha256-Z6ZmXl4BmSg9jRwPpYKMIw3fW6DYxBJEv8oboh+PbZQ="
-          },
-          "xmlRev": "ae7424d3f40bf60b3906b5b9b472cb9a7209a3a8"
-        }
-      },
-      "50.15": {
-        "df": {
-          "version": "50.15",
-          "urls": {
-            "linux": {
-              "url": "https://www.bay12games.com/dwarves/df_50_15_linux.tar.bz2",
-              "outputHash": "sha256-KkKcXfXjD7dUjQDfKtXiaKfoieRN8wJSYxyN6liBwU4="
-            }
-          }
-        },
-        "hack": {
-          "version": "50.15-r2",
-          "git": {
-            "url": "https://github.com/DFHack/dfhack.git",
-            "revision": "50.15-r2",
-            "outputHash": "sha256-6T1RXdBJdo/tvHXwYATS8emLIfDg7/0cGL4i982iHdY="
-          },
-          "xmlRev": "c6c8f15afec05d457813c003a869509901993af4"
-        }
-      },
-      "0.47.05": {
-        "df": {
-          "version": "0.47.05",
-          "urls": {
-            "linux": {
-              "url": "https://www.bay12games.com/dwarves/df_47_05_linux.tar.bz2",
-              "outputHash": "sha256-rHSm27fX2WIfQwQFCAMiq1DDX2YyNS/y6pI/bcWv/KM="
-            },
-            "darwin": {
-              "url": "https://www.bay12games.com/dwarves/df_47_05_osx.tar.bz2",
-              "outputHash": "sha256-vHmpKtuWSX1ZVGN46MmrLvZ8oiq/vZdjYW3pwuAOXyQ="
-            }
-          }
-        },
-        "hack": {
-          "version": "0.47.05-r9",
-          "git": {
-            "url": "https://github.com/cizra/dfhack.git",
-            "revision": "d61235c5ad8f9de506c9f68f54680b1bbd3b7a96",
-            "outputHash": "sha256-StyOYmBw1EenxyuiPvn+eU/o3YHAvguVXaScU4Fh75M=",
-            "refType": "rev"
-          },
-          "xmlRev": "172b218857ef6b02cb9106d72052392f521bcc8f"
-        }
-      },
-      "0.44.12": {
-        "df": {
-          "version": "0.44.12",
-          "urls": {
-            "linux": {
-              "url": "https://www.bay12games.com/dwarves/df_44_12_linux.tar.bz2",
-              "outputHash": "sha256-Wi0Vcw0htBpo2gnOPDtww+Km/RW5XGy/toV47S0tuXk="
-            },
-            "darwin": {
-              "url": "https://www.bay12games.com/dwarves/df_44_12_osx.tar.bz2",
-              "outputHash": "sha256-IY1TGZ9+ufWMA146XUTYgvG2ngfvY/mKZZDWGm/IptU="
-            }
-          }
-        },
-        "hack": {
-          "version": "0.44.12-r3",
-          "git": {
-            "url": "https://github.com/DFHack/dfhack.git",
-            "revision": "0.44.12-r3",
-            "outputHash": "sha256-8ChD4P7SpSNlhhOsrbIxoJ/T/CWobwvOY7QswxP0KK0="
-          },
-          "xmlRev": "4053321b202a29f667d64d824ba8339ec1b1df4f"
-        }
-      }
-    }
-  },
-  "therapist": {
-    "version": "42.1.21",
-    "maxDfVersion": "53.02",
-    "git": {
-      "url": "https://github.com/Dwarf-Therapist/Dwarf-Therapist.git",
-      "revision": "v42.1.21",
-      "outputHash": "sha256-chdMle+HEKwALuef36RjKbijYk+zXcNBWQNsaZXs2us="
-    }
-  }
-}
diff --git a/pkgs/games/dwarf-fortress/df_permission/2010 b/pkgs/games/dwarf-fortress/df_permission/2010
deleted file mode 100644
index dc1c0c151e0b..000000000000
--- a/pkgs/games/dwarf-fortress/df_permission/2010
+++ /dev/null
@@ -1,40 +0,0 @@
-From tarn.adams@gmail.com Sat Oct 30 00:56:16 2010
-Date: Fri, 29 Oct 2010 16:56:15 -0800
-From: Tarn Adams <tarn.adams@gmail.com>
-To: roconnor@theorem.ca
-Subject: Re: Dwarf Fortress Redistribution for NixOS
-
-Sure, that redistribution is fine.  I think I've handled the movie
-issue for next time now.  Thanks for the heads up on that.
-
-Tarn
-
-On Fri, Oct 29, 2010 at 6:56 AM,  <roconnor@theorem.ca> wrote:
-> I'd like to distribute a *slightly* modified version of Dwarf Fortress which
-> is needed to run it under the NixOS distribution of Linux (see
-> <https://nixos.org/>
->
-> Modification: The interpreter location /lib/ld-linux.so.2 in
-> lib/Dwarf_Fortress is replaced with the location of ld-linux.so.2 under the
-> NixOS distribution (which is currently
-> /nix/store/l8x3fdy1r6zf441vnqa87lzsvxrjbdz9-glibc-2.11.1/lib/ld-linux.so.2
-> but might change at a later date to something similar).
->
-> I don't need you to recompile Dwarf Fortress.  I can patch the binary itself
-> using patchelf.  I just would like your permission to redistrubute this
-> modified binary.
->
-> Thanks, I'm looking forward to trying out your game and letting other Nix
-> users try it out too.
->
-> P.S. the inital_movies are open in read/write mode instead of read-only mode
-> which causes some issues under NixOS because the inital_movies are stored
-> read-only.  I have a workaround, but you may want to consider opening these
-> files in read-only mode.
->
-> --
-> Russell O'Connor                                      <http://r6.ca/>
-> ``All talk about `theft,''' the general counsel of the American Graphophone
-> Company wrote, ``is the merest claptrap, for there exists no property in
-> ideas musical, literary or artistic, except as defined by statute.''
->
diff --git a/pkgs/games/dwarf-fortress/df_permission/2024 b/pkgs/games/dwarf-fortress/df_permission/2024
deleted file mode 100644
index cdea6958fabd..000000000000
--- a/pkgs/games/dwarf-fortress/df_permission/2024
+++ /dev/null
@@ -1,57 +0,0 @@
-From: Tarn Adams <tarn.adams@gmail.com>
-Date: Thu, 4 Apr 2024 20:18:35 -0700
-Subject: Re: Dwarf Fortress v50 Redistribution for NixOS
-To: Morgan <me@numin.it>
-
-Yeah, it's fine to continue redistributing the classic version as before.
-
-Ah, yeah, I'm aware of the command line issue.  Hopefully it can be cleaned
-up with some of the other missing functionality like legends mode image
-export.
-
-Tarn
-
-On Wed, Apr 3, 2024 at 1:26 AM Morgan <me@numin.it> wrote:
-
-> Tarn,
->
-> I maintain the Dwarf Fortress package for NixOS (<https://nixos.org>),
-> and wanted to double check with you that packaging v50.x and later is
-> still okay. One of our maintainers previously received permission, but
-> that was 14(!) years ago:
->
->
-> https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/dwarf-fortress/df_permission
->
-> Users installing Dwarf Fortress using Nix automatically pull the
-> tar.bz2 classic builds from the Bay 12 Games site. The Nix package
-> recipes make minor changes to some of the executable files; namely,
-> patching paths to shared object files like SDL, ld-linux.so, and
-> libc++ using patchelf. Users who install Nix or run NixOS can run this
-> whole process automatically and have a working Dwarf Fortress with:
->
-> `nix run nixpkgs#dwarf-fortress`
->
-> We don't and can't distribute any of the files from Steam, though
-> users who buy the game can link the Steam game data directory into
-> their Nix Dwarf Fortress data directory and use the tile packs from
-> the Steam version, if they like.
->
-> ~
->
-> Enough of that formality: thanks for the game, it's a blast and a joy
-> for the imagination. I use it to make maps for large scale (50+
-> people) D&D campaigns in Southern California.
->
-> BTW, automatic world generation mode using the command line seems to
-> be broken in v50.12. It navigates to the worldgen menu but doesn't get
-> farther. I'm hoping I can release some Nix scripts that people can use
-> to export world images and such in batch mode at some point, so I
-> don't have to even mess with extracting the game files to get
-> interesting map exports.
->
-> Thanks,
-> Morgan Jones
-> ----
-> < We are failing in translating hyperreal concepts >  -The Board
->
diff --git a/pkgs/games/dwarf-fortress/dfhack/default.nix b/pkgs/games/dwarf-fortress/dfhack/default.nix
deleted file mode 100644
index 108f3bbe908f..000000000000
--- a/pkgs/games/dwarf-fortress/dfhack/default.nix
+++ /dev/null
@@ -1,280 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchgit,
-  fetchpatch,
-  cmake,
-  fmt,
-  ninja,
-  writeScriptBin,
-  writeText,
-  perl,
-  XMLLibXML,
-  XMLLibXSLT,
-  makeWrapper,
-  zlib,
-  enableStoneSense ? true,
-  allegro5,
-  libGLU,
-  libGL,
-  SDL,
-  SDL2,
-  coreutils,
-  util-linux,
-  ncurses,
-  strace,
-  binutils,
-  gnused,
-  dfVersion,
-  dfVersions,
-}:
-
-let
-  inherit (lib)
-    getAttr
-    hasAttr
-    isAttrs
-    licenses
-    maintainers
-    optional
-    optionals
-    optionalString
-    versionOlder
-    versionAtLeast
-    ;
-
-  release =
-    if isAttrs dfVersion then
-      dfVersion
-    else if hasAttr dfVersion dfVersions.game.versions then
-      (getAttr dfVersion dfVersions.game.versions).hack
-    else
-      throw "[DFHack] Unsupported Dwarf Fortress version: ${dfVersion}";
-
-  inherit (release) version;
-  isAtLeast50 = versionAtLeast version "50.0";
-  needs50Patches = isAtLeast50 && (release.needsPatches or false);
-
-  # revision of library/xml submodule
-  inherit (release) xmlRev;
-
-  arch =
-    if stdenv.hostPlatform.system == "x86_64-linux" then
-      "64"
-    else if stdenv.hostPlatform.system == "i686-linux" then
-      "32"
-    else
-      throw "Unsupported architecture";
-
-  fakegit = writeScriptBin "git" ''
-    #! ${stdenv.shell}
-    if [ "$*" = "describe --tags --long" ]; then
-      echo "${version}-unknown"
-    elif [ "$*" = "describe --tags --abbrev=8 --long" ]; then
-      echo "${version}-unknown"
-    elif [ "$*" = "describe --tags --abbrev=8 --exact-match" ]; then
-      echo "${version}"
-    elif [ "$*" = "rev-parse HEAD" ]; then
-      if [ "$(dirname "$(pwd)")" = "xml" ]; then
-        echo "${xmlRev}"
-      else
-        echo "refs/tags/${version}"
-      fi
-    elif [ "$*" = "rev-parse HEAD:library/xml" ]; then
-      echo "${xmlRev}"
-    else
-      echo "Unhandled git command: '$*'" >&2
-      exit 1
-    fi
-  '';
-
-  needFetchOverrides = versionAtLeast version "53.07-r1";
-
-  fetchOverrides = writeText "fetch-overrides.cmake" ''
-    include_guard(GLOBAL)
-    function(cmake_language_dependency_provider method package_name)
-      if(package_name STREQUAL "fmt")
-        find_package(fmt CONFIG QUIET)
-        if(fmt_FOUND)
-          set(''${package_name}_PROVIDER_SATISFIED TRUE PARENT_SCOPE)
-          return()
-        endif()
-      endif()
-    endfunction()
-  '';
-in
-stdenv.mkDerivation {
-  pname = "dfhack";
-  inherit version;
-
-  # Beware of submodules
-  src = fetchgit (
-    {
-      inherit (release.git) url;
-      hash = release.git.outputHash;
-      fetchSubmodules = true;
-    }
-    // (
-      if (release.git.refType or "tag") == "rev" then
-        { rev = release.git.revision; }
-      else
-        { tag = release.git.revision; }
-    )
-  );
-
-  patches =
-    optional (versionOlder version "0.44.12-r3") (fetchpatch {
-      name = "fix-stonesense.patch";
-      url = "https://github.com/DFHack/stonesense/commit/f5be6fe5fb192f01ae4551ed9217e97fd7f6a0ae.patch";
-      extraPrefix = "plugins/stonesense/";
-      stripLen = 1;
-      hash = "sha256-wje6Mkct29eyMOcJnbdefwBOLJko/s4JcJe52ojuW+8=";
-    })
-    ++ optional (versionOlder version "0.47.04-r1") (fetchpatch {
-      name = "fix-protobuf.patch";
-      url = "https://github.com/DFHack/dfhack/commit/7bdf958518d2892ee89a7173224a069c4a2190d8.patch";
-      hash = "sha256-p+mKhmYbnhWKNiGPMjbYO505Gcg634n0nudqH0NX3KY=";
-    })
-    ++ optional needs50Patches (fetchpatch {
-      name = "use-system-sdl2.patch";
-      url = "https://github.com/DFHack/dfhack/commit/734fb730d72e53ebe67f4a041a24dd7c50307ee3.patch";
-      hash = "sha256-uLX0gdVSzKEVibyUc1UxcQzdYkRm6D8DF+1eSOxM+qU=";
-    })
-    ++ optional needs50Patches (fetchpatch {
-      name = "rename-lerp.patch";
-      url = "https://github.com/DFHack/dfhack/commit/389dcf5cfcdb8bfb8deeb05fa5756c9f4f5709d1.patch";
-      hash = "sha256-QuDtGURhP+nM+x+8GIKO5LrMcmBkl9JSHHIeqzqGIPQ=";
-    })
-    # Newer versions use SDL_GetBasePath and SDL_GetPrefPath with a Windows-esque directory
-    # that mismatches where we have historically stored data in nixpkgs:
-    # https://github.com/libsdl-org/SDL/blob/release-2.24.x/src/filesystem/unix/SDL_sysfilesystem.c#L136
-    # Use SDL_GetPrefPath since this takes XDG_DATA_HOME into account (which is correct).
-    ++ optional (versionAtLeast version "52.02-r2") ./use-df-linux-dir.patch;
-
-  env = {
-    # gcc 11 fix
-    CXXFLAGS = optionalString (versionOlder version "0.47.05-r3") "-fpermissive";
-
-    NIX_CFLAGS_COMPILE = toString (
-      [
-        "-Wno-error=deprecated-enum-enum-conversion"
-      ]
-      ++ optionals (versionOlder version "0.47") [
-        "-fpermissive"
-      ]
-    );
-  };
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    perl
-    XMLLibXML
-    XMLLibXSLT
-    makeWrapper
-    fakegit
-  ];
-
-  # We don't use system libraries because dfhack needs old C++ ABI.
-  buildInputs = [
-    zlib
-  ]
-  ++ optional isAtLeast50 SDL2
-  ++ optional (!isAtLeast50) SDL
-  ++ optionals enableStoneSense [
-    allegro5
-    libGLU
-    libGL
-  ]
-  ++ optionals needFetchOverrides [
-    fmt
-  ];
-
-  preConfigure = ''
-    # Trick the build system into believing we have .git.
-    mkdir -p .git/modules/library/xml
-    touch .git/index .git/modules/library/xml/index
-  '';
-
-  cmakeFlags = [
-    # Race condition in `Generating codegen.out.xml and df/headers` that is fixed when using Ninja.
-    "-GNinja"
-    "-DDFHACK_BUILD_ARCH=${arch}"
-
-    # Don't download anything.
-    "-DDOWNLOAD_RUBY=OFF"
-    "-DUSE_SYSTEM_SDL2=ON"
-
-    # Ruby support with dfhack is very spotty and was removed in version 50.
-    "-DBUILD_RUBY=OFF"
-  ]
-  ++ optionals enableStoneSense [
-    "-DBUILD_STONESENSE=ON"
-    "-DSTONESENSE_INTERNAL_SO=OFF"
-  ]
-  ++ optionals needFetchOverrides [
-    "-DFETCHCONTENT_FULLY_DISCONNECTED=ON"
-    "-DCMAKE_PROJECT_TOP_LEVEL_INCLUDES=${fetchOverrides}"
-  ];
-
-  preFixup = ''
-    # Wrap dfhack scripts.
-    if [ -f $out/dfhack ]; then
-      wrapProgram $out/dfhack \
-        --inherit-argv0 \
-        --set-default SteamAppId 0 \
-        --set-default DFHACK_NO_RENAME_LIBSTDCXX 1 \
-        --suffix PATH : ${
-          lib.makeBinPath [
-            coreutils
-            util-linux
-            strace
-            gnused
-            binutils
-            ncurses
-          ]
-        }
-    fi
-
-    if [ -f $out/dfhack-run ]; then
-      wrapProgram $out/dfhack-run \
-        --inherit-argv0 \
-        --suffix PATH : ${
-          lib.makeBinPath [
-            coreutils
-          ]
-        }
-    fi
-
-    # Create a dfhackrc that changes to the correct home directory.
-    cat <<EOF > $out/.dfhackrc
-    #!/usr/bin/env bash
-    # nixpkgs dfhackrc helper
-    if [ -d "\$NIXPKGS_DF_HOME" ]; then
-      cd "\$NIXPKGS_DF_HOME"
-      DF_DIR="\$NIXPKGS_DF_HOME"
-    fi
-    export DF_DIR
-    EOF
-  '';
-
-  passthru = {
-    inherit dfVersion;
-  };
-
-  meta = {
-    description = "Memory hacking library for Dwarf Fortress and a set of tools that use it";
-    homepage = "https://github.com/DFHack/dfhack/";
-    license = licenses.zlib;
-    platforms = [
-      "x86_64-linux"
-      "i686-linux"
-    ];
-    maintainers = with maintainers; [
-      robbinch
-      a1russell
-      cizra
-      numinit
-    ];
-  };
-}
diff --git a/pkgs/games/dwarf-fortress/dfhack/use-df-linux-dir.patch b/pkgs/games/dwarf-fortress/dfhack/use-df-linux-dir.patch
deleted file mode 100644
index 8b8fcabfdd62..000000000000
--- a/pkgs/games/dwarf-fortress/dfhack/use-df-linux-dir.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-diff --git a/library/modules/Filesystem.cpp b/library/modules/Filesystem.cpp
-index 7a6b09a50..d5827f016 100644
---- a/library/modules/Filesystem.cpp
-+++ b/library/modules/Filesystem.cpp
-@@ -232,17 +232,10 @@ std::filesystem::path Filesystem::canonicalize(std::filesystem::path p) noexcept
- 
- std::filesystem::path Filesystem::getInstallDir() noexcept
- {
--    return std::filesystem::path{ DFSDL::DFSDL_GetBasePath() };
-+    return std::filesystem::path{ DFSDL::DFSDL_GetPrefPath("", "df_linux") };
- }
- 
- std::filesystem::path Filesystem::getBaseDir() noexcept
- {
--    auto getsavebase = []() {
--        // assume portable mode is _on_ if init is missing
--        if (!df::global::init || df::global::init->media.flag.is_set(df::enums::init_media_flags::PORTABLE_MODE))
--            return DFSDL::DFSDL_GetBasePath();
--        else
--            return DFSDL::DFSDL_GetPrefPath("Bay 12 Games", "Dwarf Fortress");
--        };
--    return std::filesystem::path{ getsavebase() };
-+    return std::filesystem::path{ DFSDL::DFSDL_GetPrefPath("", "df_linux") };
- }
-
diff --git a/pkgs/games/dwarf-fortress/dwarf-therapist/default.nix b/pkgs/games/dwarf-fortress/dwarf-therapist/default.nix
deleted file mode 100644
index a9d04d70ddb8..000000000000
--- a/pkgs/games/dwarf-fortress/dwarf-therapist/default.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  qtbase,
-  qtdeclarative,
-  cmake,
-  ninja,
-  dfVersions,
-
-  # see: https://github.com/Dwarf-Therapist/Dwarf-Therapist/releases
-  version ? dfVersions.therapist.version,
-  maxDfVersion ? dfVersions.therapist.maxDfVersion,
-  hash ? dfVersions.therapist.git.outputHash,
-}:
-
-stdenv.mkDerivation {
-  pname = "dwarf-therapist";
-
-  inherit version;
-
-  src = fetchFromGitHub {
-    owner = "Dwarf-Therapist";
-    repo = "Dwarf-Therapist";
-    tag = "v${version}";
-    inherit hash;
-  };
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-  ];
-  buildInputs = [
-    qtbase
-    qtdeclarative
-  ];
-
-  enableParallelBuilding = true;
-
-  cmakeFlags = [
-    "-GNinja"
-    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
-  ];
-
-  installPhase =
-    if stdenv.hostPlatform.isDarwin then
-      ''
-        mkdir -p $out/Applications
-        cp -r DwarfTherapist.app $out/Applications
-      ''
-    else
-      null;
-
-  dontWrapQtApps = true;
-
-  passthru = {
-    inherit maxDfVersion;
-  };
-
-  meta = {
-    mainProgram = "dwarftherapist";
-    description = "Tool to manage dwarves in a running game of Dwarf Fortress";
-    maintainers = with lib.maintainers; [
-      bendlas
-      numinit
-    ];
-    license = lib.licenses.mit;
-    platforms = lib.platforms.x86;
-    homepage = "https://github.com/Dwarf-Therapist/Dwarf-Therapist";
-  };
-}
diff --git a/pkgs/games/dwarf-fortress/dwarf-therapist/dwarf-therapist.in b/pkgs/games/dwarf-fortress/dwarf-therapist/dwarf-therapist.in
deleted file mode 100644
index 5ae0a35b5e20..000000000000
--- a/pkgs/games/dwarf-fortress/dwarf-therapist/dwarf-therapist.in
+++ /dev/null
@@ -1,25 +0,0 @@
-#!@stdenv_shell@ -e
-
-[ -z "$DT_DIR" ] && DT_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/dwarftherapist"
-
-install_dir="@install@"
-therapist_dir="@therapist@"
-
-@cat@ <<EOF >&2
-Using $DT_DIR as Dwarf Therapist overlay directory.
-EOF
-
-update_path() {
-  local path="$1"
-
-  @mkdir@ -p "$DT_DIR/$(@dirname@ "$path")"
-  if [ ! -e "$DT_DIR/$path" ] || [ -L "$DT_DIR/$path" ]; then
-    @rm@ -f "$DT_DIR/$path"
-    @ln@ -s "$install_dir/share/dwarftherapist/$path" "$DT_DIR/$path"
-  fi
-}
-
-cd "$install_dir/share/dwarftherapist"
-update_path memory_layouts
-
-exec "$therapist_dir/bin/dwarftherapist" "$@"
diff --git a/pkgs/games/dwarf-fortress/dwarf-therapist/wrapper.nix b/pkgs/games/dwarf-fortress/dwarf-therapist/wrapper.nix
deleted file mode 100644
index 7fc0ecc31643..000000000000
--- a/pkgs/games/dwarf-fortress/dwarf-therapist/wrapper.nix
+++ /dev/null
@@ -1,136 +0,0 @@
-{
-  lib,
-  stdenv,
-  writeText,
-  dwarf-therapist,
-  dwarf-fortress,
-  dfhack,
-  mkDfWrapper,
-  replaceVars,
-  coreutils,
-  wrapQtAppsHook,
-  expect,
-  xvfb-run,
-}:
-
-let
-  platformSlug =
-    let
-      prefix = if dwarf-fortress.baseVersion >= 50 then "-classic_" else "_";
-      base = if stdenv.hostPlatform.is32bit then "linux32" else "linux64";
-    in
-    prefix + base;
-  inifile = "linux/v0.${toString dwarf-fortress.baseVersion}.${dwarf-fortress.patchVersion}${platformSlug}.ini";
-  unsupportedVersion = lib.versionOlder dwarf-therapist.maxDfVersion dwarf-fortress.dfVersion;
-
-  # Used to run dfhack to produce a Therapist ini file for the current memory map.
-  # See: http://www.bay12forums.com/smf/index.php?topic=168411.msg8532557#msg8532557
-  dfHackExpectScript = writeText "dfhack.exp" ''
-    spawn xvfb-run dfhack +devel/export-dt-ini
-    expect "DFHack is ready. Have a nice day!"
-    send "die\r"
-  '';
-
-  dfHackWrapper = mkDfWrapper {
-    inherit dwarf-fortress dfhack;
-    enableDFHack = true;
-  };
-in
-
-stdenv.mkDerivation {
-  pname = "dwarf-therapist";
-  inherit (dwarf-therapist) version meta maxDfVersion;
-  inherit (dwarf-fortress) dfVersion;
-
-  wrapper = replaceVars ./dwarf-therapist.in {
-    stdenv_shell = "${stdenv.shell}";
-    rm = "${coreutils}/bin/rm";
-    ln = "${coreutils}/bin/ln";
-    cat = "${coreutils}/bin/cat";
-    mkdir = "${coreutils}/bin/mkdir";
-    dirname = "${coreutils}/bin/dirname";
-    therapist = "${dwarf-therapist}";
-    # replaced in buildCommand
-    install = null;
-  };
-
-  paths = [ dwarf-therapist ];
-
-  nativeBuildInputs = [
-    wrapQtAppsHook
-  ]
-  ++ lib.optionals unsupportedVersion [
-    expect
-    xvfb-run
-    dfHackWrapper
-  ];
-
-  passthru = { inherit dwarf-fortress dwarf-therapist; };
-
-  buildCommand =
-    lib.optionalString unsupportedVersion ''
-      fixupMemoryMaps() (
-        local output="$1"
-        local orig_md5="$2"
-        local patched_md5="$3"
-        echo "It doesn't support DF $dfVersion out of the box, so we're doing it the hard way."
-        export HOME="$(mktemp -dt dfhack.XXXXXX)"
-        export XDG_DATA_HOME="$HOME/.local/share"
-        expect ${dfHackExpectScript} | tr -d '\r'
-        local ini="$XDG_DATA_HOME/df_linux/therapist.ini"
-        if [ -f "$ini" ]; then
-          if grep -q "$patched_md5" "$ini"; then
-            cp -v "$ini" "$output"
-          else
-            echo "Couldn't find MD5 ($patched_md5) in $ini"
-            exit 1
-          fi
-        else
-          echo "Couldn't find $ini!"
-          exit 1
-        fi
-      )
-    ''
-    + lib.optionalString (!unsupportedVersion) ''
-      fixupMemoryMaps() {
-        echo "It should support DF $dfVersion, but we couldn't find any memory maps."
-        echo "This is a nixpkgs bug, please report it!"
-        exit 1
-      }
-    ''
-    + ''
-      mkdir -p $out/bin
-
-      install -Dm755 $wrapper $out/bin/dwarftherapist
-      ln -s $out/bin/dwarftherapist $out/bin/DwarfTherapist
-
-      substituteInPlace $out/bin/dwarftherapist \
-        --subst-var-by install $out
-      wrapQtApp $out/bin/dwarftherapist
-
-      # Fix up memory layouts
-      input_file="${dwarf-therapist}/share/dwarftherapist/memory_layouts/${inifile}"
-      output_file="$out/share/dwarftherapist/memory_layouts/${inifile}"
-      rm -f "$output_file"
-      mkdir -p "$(dirname -- "$output_file")"
-
-      orig_md5=$(cat "${dwarf-fortress}/hash.md5.orig" | cut -c1-8)
-      patched_md5=$(cat "${dwarf-fortress}/hash.md5" | cut -c1-8)
-
-      if [ -f "$input_file" ]; then
-        echo "[Dwarf Therapist Wrapper] Fixing Dwarf Fortress MD5 prefix:"
-        echo "  Input:   $input_file"
-        echo "  Search:  $orig_md5"
-        echo "  Output:  $output_file"
-        echo "  Replace: $patched_md5"
-
-        substitute "$input_file" "$output_file" --replace-fail "$orig_md5" "$patched_md5"
-      else
-        echo "[Dwarf Therapist Wrapper] OH NO! No memory maps found!"
-        echo "This version of Therapist ($dfVersion) has max DF version $maxDfVersion."
-        fixupMemoryMaps "$output_file" "$orig_md5" "$patched_md5"
-      fi
-    '';
-
-  preferLocalBuild = true;
-}
diff --git a/pkgs/games/dwarf-fortress/game.nix b/pkgs/games/dwarf-fortress/game.nix
deleted file mode 100644
index e5d52e9cb85a..000000000000
--- a/pkgs/games/dwarf-fortress/game.nix
+++ /dev/null
@@ -1,201 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  SDL,
-  SDL2,
-  SDL2_image,
-  SDL2_mixer,
-  fmodex,
-  dwarf-fortress-unfuck,
-  autoPatchelfHook,
-
-  # Our own "unfuck" libs for macOS
-  ncurses,
-  gcc,
-
-  dfVersion,
-  dfVersions,
-}:
-
-let
-  inherit (lib)
-    attrNames
-    elemAt
-    getAttr
-    getLib
-    hasAttr
-    licenses
-    maintainers
-    optional
-    optionals
-    optionalString
-    splitVersion
-    toInt
-    ;
-
-  # Map Dwarf Fortress platform names to Nixpkgs platform names.
-  platforms = {
-    x86_64-linux = "linux";
-  };
-
-  dfVersionTuple = splitVersion dfVersion;
-  dfVersionBaseIndex =
-    let
-      x = (builtins.length dfVersionTuple) - 2;
-    in
-    if x >= 0 then x else 0;
-  baseVersion = toInt (elemAt dfVersionTuple dfVersionBaseIndex);
-  patchVersion = elemAt dfVersionTuple (dfVersionBaseIndex + 1);
-
-  isAtLeast50 = baseVersion >= 50;
-  enableUnfuck =
-    !isAtLeast50
-    && dwarf-fortress-unfuck != null
-    && (dwarf-fortress-unfuck.dfVersion or null) == dfVersion;
-
-  game =
-    if hasAttr dfVersion dfVersions.game.versions then
-      (getAttr dfVersion dfVersions.game.versions).df
-    else
-      throw "Unknown Dwarf Fortress version: ${dfVersion}";
-  dfPlatform =
-    if hasAttr stdenv.hostPlatform.system platforms then
-      getAttr stdenv.hostPlatform.system platforms
-    else
-      throw "Unsupported system: ${stdenv.hostPlatform.system}";
-  url =
-    if hasAttr dfPlatform game.urls then
-      getAttr dfPlatform game.urls
-    else
-      throw "Unsupported dfPlatform: ${dfPlatform}";
-  exe =
-    if stdenv.hostPlatform.isLinux then
-      if baseVersion >= 50 then "dwarfort" else "libs/Dwarf_Fortress"
-    else
-      "dwarfort.exe";
-in
-
-stdenv.mkDerivation {
-  pname = "dwarf-fortress";
-  version = dfVersion;
-
-  src = fetchurl {
-    inherit (url) url;
-    hash = url.outputHash;
-  };
-
-  sourceRoot = ".";
-
-  postUnpack = ''
-    directory=${
-      if stdenv.hostPlatform.isLinux then
-        "df_linux"
-      else if stdenv.hostPlatform.isDarwin then
-        "df_osx"
-      else
-        throw "Unsupported system"
-    }
-    if [ -d "$directory" ]; then
-      mv "$directory/"* .
-    fi
-  '';
-
-  nativeBuildInputs = optional stdenv.hostPlatform.isLinux autoPatchelfHook;
-  buildInputs =
-    optionals isAtLeast50 [
-      SDL2
-      SDL2_image
-      SDL2_mixer
-    ]
-    ++ optional (!isAtLeast50) SDL
-    ++ optional enableUnfuck dwarf-fortress-unfuck
-    ++ [ (lib.getLib stdenv.cc.cc) ];
-
-  installPhase = ''
-    runHook preInstall
-
-    exe=$out/${exe}
-    mkdir -p $out
-    cp -r * $out
-
-    # Clean up OS X detritus in the tarball.
-    find $out -type f -name '._*' -exec rm -rf {} \;
-
-    # Lots of files are +x in the newer releases...
-    find $out -type d -exec chmod 0755 {} \;
-    find $out -type f -exec chmod 0644 {} \;
-    chmod +x $exe
-    [ -f $out/df ] && chmod +x $out/df
-    [ -f $out/run_df ] && chmod +x $out/run_df
-
-    # We don't need any of these since they will just break autoPatchelf on <version 50.
-    [ -d $out/libs ] && rm -rf $out/libs/*.so $out/libs/*.so.* $out/libs/*.dylib
-
-    # Store the original hash
-    md5sum $exe | awk '{ print $1 }' > $out/hash.md5.orig
-    echo "Original MD5: $(<$out/hash.md5.orig)" >&2
-  ''
-  + optionalString stdenv.hostPlatform.isDarwin ''
-    # My custom unfucked dwarfort.exe for macOS. Can't use
-    # absolute paths because original doesn't have enough
-    # header space. Someone plz break into Tarn's house & put
-    # -headerpad_max_install_names into his LDFLAGS.
-
-    ln -s ${getLib ncurses}/lib/libncurses.dylib $out/libs
-    ln -s ${getLib gcc.cc}/lib/libstdc++.6.dylib $out/libs
-    ln -s ${getLib gcc.cc}/lib/libgcc_s.1.dylib $out/libs
-    ln -s ${getLib fmodex}/lib/libfmodex.dylib $out/libs
-
-    install_name_tool \
-      -change /usr/lib/libncurses.5.4.dylib \
-              @executable_path/libs/libncurses.dylib \
-      -change /usr/local/lib/x86_64/libstdc++.6.dylib \
-              @executable_path/libs/libstdc++.6.dylib \
-      $exe
-  ''
-  + ''
-    runHook postInstall
-  '';
-
-  preFixup = ''
-    recompute_hash() {
-      # Store the new hash as the very last step.
-      exe=$out/${exe}
-      md5sum $exe | awk '{ print $1 }' > $out/hash.md5
-      echo "Patched MD5: $(<$out/hash.md5)" >&2
-    }
-
-    # Ensure that this runs after autoPatchelfHook.
-    trap recompute_hash EXIT
-  '';
-
-  passthru = {
-    inherit
-      baseVersion
-      patchVersion
-      dfVersion
-      exe
-      ;
-    updateScript = {
-      command = [ ./update.rb ];
-      attrPath = "dwarf-fortress-packages";
-      supportedFeatures = [ "commit" ];
-    };
-  };
-
-  meta = {
-    description = "Single-player fantasy game with a randomly generated adventure world";
-    homepage = "https://www.bay12games.com/dwarves/";
-    license = licenses.unfreeRedistributable;
-    platforms = attrNames platforms;
-    maintainers = with maintainers; [
-      a1russell
-      robbinch
-      roconnor
-      numinit
-      shazow
-    ];
-    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-  };
-}
diff --git a/pkgs/games/dwarf-fortress/lazy-pack.nix b/pkgs/games/dwarf-fortress/lazy-pack.nix
deleted file mode 100644
index f6333355c157..000000000000
--- a/pkgs/games/dwarf-fortress/lazy-pack.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  stdenvNoCC,
-  lib,
-  buildEnv,
-  df-games,
-  themes,
-  latestVersion,
-  versionToName,
-  dfVersion ? latestVersion,
-  # This package should, at any given time, provide an opinionated "optimal"
-  # DF experience. It's the equivalent of the Lazy Newbie Pack, that is, and
-  # should contain every utility available unless you disable them.
-  enableDFHack ? stdenvNoCC.hostPlatform.isLinux,
-  enableTWBT ? enableDFHack,
-  enableSoundSense ? true,
-  enableStoneSense ? true,
-  enableDwarfTherapist ? true,
-  enableLegendsBrowser ? true,
-  legends-browser,
-  theme ? themes.phoebus,
-  # General config options:
-  enableIntro ? true,
-  enableTruetype ? null, # defaults to 24, see init.txt
-  enableFPS ? false,
-  enableTextMode ? false,
-  enableSound ? true,
-}:
-
-let
-  inherit (lib)
-    getAttr
-    hasAttr
-    licenses
-    maintainers
-    optional
-    platforms
-    ;
-
-  dfGame = versionToName dfVersion;
-  dwarf-fortress =
-    if hasAttr dfGame df-games then
-      getAttr dfGame df-games
-    else
-      throw "Unknown Dwarf Fortress version: ${dfVersion}";
-  dwarf-therapist = dwarf-fortress.dwarf-therapist;
-
-  mainProgram = if enableDFHack then "dfhack" else "dwarf-fortress";
-in
-buildEnv {
-  pname = "dwarf-fortress-full";
-  version = dfVersion;
-  paths = [
-    (dwarf-fortress.override {
-      inherit
-        enableDFHack
-        enableTWBT
-        enableSoundSense
-        enableStoneSense
-        theme
-        enableIntro
-        enableTruetype
-        enableFPS
-        enableTextMode
-        enableSound
-        ;
-    })
-  ]
-  ++ optional enableDwarfTherapist dwarf-therapist
-  ++ optional enableLegendsBrowser legends-browser;
-
-  meta = {
-    inherit mainProgram;
-    description = "Opinionated wrapper for Dwarf Fortress";
-    maintainers = with maintainers; [
-      Baughn
-      numinit
-    ];
-    license = licenses.mit;
-    platforms = platforms.all;
-    homepage = "https://github.com/NixOS/nixpkgs/";
-  };
-}
diff --git a/pkgs/games/dwarf-fortress/legends-browser/default.nix b/pkgs/games/dwarf-fortress/legends-browser/default.nix
deleted file mode 100644
index 708e0d719cae..000000000000
--- a/pkgs/games/dwarf-fortress/legends-browser/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  buildEnv,
-  writeShellScriptBin,
-  fetchurl,
-  jre,
-}:
-
-let
-  version = "1.19.2";
-
-  jar = fetchurl {
-    url = "https://github.com/robertjanetzko/LegendsBrowser/releases/download/${version}/legendsbrowser-${version}.jar";
-    hash = "sha256-jkv7InwaRn0K3VAa0LqkYpH6TnrT/tGYBtbvNGM6t98=";
-  };
-
-  script = writeShellScriptBin "legends-browser" ''
-    set -eu
-    BASE="$HOME/.local/share/df_linux/legends-browser/"
-    mkdir -p "$BASE"
-    cd "$BASE"
-    if [[ ! -e legendsbrowser.properties ]]; then
-      echo 'Creating initial configuration for legends-browser'
-      echo "last=$(cd ..; pwd)" > legendsbrowser.properties
-    fi
-    exec ${jre}/bin/java -jar ${jar}
-  '';
-in
-
-buildEnv {
-  inherit version;
-  pname = "legends-browser";
-  paths = [ script ];
-
-  meta = {
-    description = "Multi-platform, open source, java-based legends viewer for dwarf fortress";
-    maintainers = with lib.maintainers; [
-      Baughn
-      numinit
-    ];
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    license = lib.licenses.mit;
-    platforms = lib.platforms.all;
-    homepage = "https://github.com/robertjanetzko/LegendsBrowser";
-  };
-}
diff --git a/pkgs/games/dwarf-fortress/soundsense.nix b/pkgs/games/dwarf-fortress/soundsense.nix
deleted file mode 100644
index fdb25bd10598..000000000000
--- a/pkgs/games/dwarf-fortress/soundsense.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-  dos2unix,
-  soundPack ? stdenv.mkDerivation {
-    name = "soundsense-soundpack";
-    src = fetchzip {
-      url = "https://df.zweistein.cz/soundsense/soundpack.zip";
-      hash = "sha256-yjlhBLYYv/FXsk5IpiZNDG2ugDldaD5mf+Dyc6es4GM=";
-    };
-    installPhase = ''
-      cp -r . $out
-    '';
-  },
-}:
-
-stdenv.mkDerivation rec {
-  version = "2016-1_196";
-  dfVersion = "0.44.12";
-  inherit soundPack;
-  pname = "soundsense";
-  src = fetchzip {
-    url = "https://df.zweistein.cz/soundsense/soundSense_${version}.zip";
-    hash = "sha256-c+LOUxmJaZ3VqVOBYSQypiZxWyNAXOlRQVD3QZPReb4=";
-  };
-  nativeBuildInputs = [ dos2unix ];
-  buildPhase = ''
-    dos2unix soundSense.sh
-    chmod +x soundSense.sh
-  '';
-  installPhase = ''
-    mkdir $out
-    cp -R . $out/soundsense
-    ln -s $out/soundsense/dfhack $out/hack
-    ln -s $soundPack $out/soundsense/packs
-  '';
-  passthru = { inherit version dfVersion; };
-  meta = {
-    description = "Plays sound based on Dwarf Fortress game logs";
-    maintainers = with lib.maintainers; [
-      numinit
-    ];
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.all;
-    homepage = "https://df.zweistein.cz/soundsense";
-  };
-}
diff --git a/pkgs/games/dwarf-fortress/themes/default.nix b/pkgs/games/dwarf-fortress/themes/default.nix
deleted file mode 100644
index 0c89c9cfa339..000000000000
--- a/pkgs/games/dwarf-fortress/themes/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib, fetchFromGitHub, ... }:
-
-let
-  inherit (lib)
-    importJSON
-    licenses
-    listToAttrs
-    maintainers
-    platforms
-    ;
-in
-
-listToAttrs (
-  map (v: {
-    inherit (v) name;
-    value = fetchFromGitHub {
-      pname = v.name;
-      version = v.version;
-      owner = "DFgraphics";
-      repo = v.name;
-      rev = v.version;
-      sha256 = v.sha256;
-      meta = {
-        platforms = platforms.all;
-        maintainers = [
-          maintainers.shazow
-        ];
-        license = licenses.unfree;
-      };
-    };
-  }) (importJSON ./themes.json)
-)
diff --git a/pkgs/games/dwarf-fortress/themes/themes.json b/pkgs/games/dwarf-fortress/themes/themes.json
deleted file mode 100644
index 1b2449addf40..000000000000
--- a/pkgs/games/dwarf-fortress/themes/themes.json
+++ /dev/null
@@ -1,87 +0,0 @@
-[
-  {
-    "name": "afro-graphics",
-    "version": "47.05",
-    "sha256": "0gqrxb4bbx1h93xjz4ygd7yp8g5barj2zc6y7xvr94ww8b9a2r28"
-  },
-  {
-    "name": "autoreiv",
-    "version": "47.01",
-    "sha256": "1c2xchlfq7ajpcq8qgrzkw5yfgm0k3fiwq6n7l4724dlbim3rjp2"
-  },
-  {
-    "name": "cla",
-    "version": "0.47.xx-v26.3",
-    "sha256": "0ca81r3821jja4pqib75qxcsgg3s0wxzyq1jb4jc0495cvzxw7qa"
-  },
-  {
-    "name": "dfgraphics",
-    "version": "42.05",
-    "sha256": "18xyqn458hh8l2qgbvrvz17nbp6yk91d7rqlxlp1g5wr9qfq28rp"
-  },
-  {
-    "name": "gemset",
-    "version": "47.05",
-    "sha256": "1ivsbj71w3zwxnaz0405xhqhn4yzdfziijc0s0vmbmcphhhqnjaj"
-  },
-  {
-    "name": "ironhand",
-    "version": "47.05",
-    "sha256": "003yrwishkzf6nvr6xlldbnd3x7rf5ds7l91mc0npdq1lcl0br9w"
-  },
-  {
-    "name": "jolly-bastion",
-    "version": "47.04",
-    "sha256": "0799ad90g62nvpdcl6zq3vr2nvfc62lprm4br9n2hbs8wgrra6rq"
-  },
-  {
-    "name": "mayday",
-    "version": "47.05",
-    "sha256": "17sdvr9a98xx5r2nrr3m4jlddvlb4h6qlch8r23g9g4mj0hsifnj"
-  },
-  {
-    "name": "meph",
-    "version": "47.05_v5.5.1-V",
-    "sha256": "1kiqxiqw686dii5x7zav2nsw15csg0grv4h8hrb764rl4fw6x9nl"
-  },
-  {
-    "name": "obsidian",
-    "version": "47.05",
-    "sha256": "1dkwdwm52fsj4gqqqr5vppbsk8a4kd3i7d3qawawgl0qn6q139xs"
-  },
-  {
-    "name": "phoebus",
-    "version": "47.05",
-    "sha256": "18pn3dqyk9hp82gva92c6y3vk52s366rrx74rdnvahswdr5dmq4d"
-  },
-  {
-    "name": "rally-ho",
-    "version": "47.05",
-    "sha256": "1h3jqq0yq2rbzbl70sq85lgdpwswczpay16kqfwq1n8zdisl4gqn"
-  },
-  {
-    "name": "spacefox",
-    "version": "47.05a",
-    "sha256": "1y1rbsxr1m0mb2k02q6gh24c4nyqc9lw98dvfckp2bzc5f9cx3ks"
-  },
-  {
-    "name": "taffer",
-    "version": "47.04",
-    "sha256": "1ly2sc0pb2kybb8grj19zx372whblmd0bj8p64akpi2rrywi13sy"
-  },
-  {
-    "name": "tergel",
-    "version": "47.01",
-    "sha256": "142sd1i11vvirn68rp4gqzl67ww597df1lc57ycnpnz0n3q39kxy"
-  },
-  {
-    "name": "vettlingr",
-    "version": "47.05",
-    "sha256": "0s1vy3ssp1hk8f6wlkz09xy5v747dpbsgw5vi6i1mq3lnlcy68vq"
-  },
-  {
-    "name": "wanderlust",
-    "version": "47.04",
-    "sha256": "1z56m8zplq5d18sbkwg5lwcy8iwfa5hbxixsm3hdxm04qyld1z89"
-  }
-]
diff --git a/pkgs/games/dwarf-fortress/themes/update.sh b/pkgs/games/dwarf-fortress/themes/update.sh
deleted file mode 100755
index 1b652bf49943..000000000000
--- a/pkgs/games/dwarf-fortress/themes/update.sh
+++ /dev/null
@@ -1,8 +0,0 @@
-#!/usr/bin/env nix-shell
-#! nix-shell -i bash -p jq nix coreutils curl nix-prefetch-git
-
-curl "https://api.github.com/users/dfgraphics/repos" | jq -r '.[].name | ascii_downcase' | while read repo; do
-    version="$(curl "https://api.github.com/repos/DFgraphics/${repo}/releases/latest" | jq -r .tag_name)"
-    sha256="$(nix-prefetch-git "https://github.com/DFgraphics/${repo}" "${version}" | jq -r ".sha256")"
-    echo "{}" | jq ".name=\"${repo}\" | .version=\"${version}\" | .sha256=\"${sha256}\""
-done | jq -s . > themes.json
diff --git a/pkgs/games/dwarf-fortress/twbt/default.nix b/pkgs/games/dwarf-fortress/twbt/default.nix
deleted file mode 100644
index 85cca0998fbc..000000000000
--- a/pkgs/games/dwarf-fortress/twbt/default.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  stdenvNoCC,
-  lib,
-  fetchurl,
-  unzip,
-  dfVersion,
-}:
-
-let
-  inherit (lib)
-    getAttr
-    hasAttr
-    licenses
-    maintainers
-    platforms
-    ;
-
-  twbt-releases = {
-    "0.44.12" = {
-      twbtRelease = "6.54";
-      hash = "sha256-cKomZmTLHab9K8k0pZsB2uMf3D5/SVhy2GRusLdp7oE=";
-      prerelease = false;
-    };
-    "0.47.05" = {
-      twbtRelease = "6.xx";
-      dfhackRelease = "0.47.05-r8";
-      hash = "sha256-qiNs6iMAUNGiq0kpXqEs4u4Wcrjf6/qA/dzBe947Trc=";
-      prerelease = false;
-    };
-  };
-
-  release =
-    if hasAttr dfVersion twbt-releases then
-      getAttr dfVersion twbt-releases
-    else
-      throw "[TWBT] Unsupported Dwarf Fortress version: ${dfVersion}";
-in
-
-stdenvNoCC.mkDerivation rec {
-  pname = "twbt";
-  version = release.twbtRelease;
-
-  src = fetchurl {
-    url =
-      if version == "6.xx" then
-        "https://github.com/thurin/df-twbt/releases/download/${release.dfhackRelease}/twbt-${version}-linux64-${release.dfhackRelease}.zip"
-      else
-        "https://github.com/mifki/df-twbt/releases/download/v${version}/twbt-${version}-linux.zip";
-    inherit (release) hash;
-  };
-
-  sourceRoot = ".";
-
-  outputs = [
-    "lib"
-    "art"
-    "out"
-  ];
-
-  nativeBuildInputs = [ unzip ];
-
-  installPhase = ''
-    mkdir -p $lib/hack/{plugins,lua} $art/data/art
-    cp -a */twbt.plug.so $lib/hack/plugins/
-    cp -a *.lua $lib/hack/lua/
-    cp -a *.png $art/data/art/
-  '';
-
-  passthru = {
-    inherit dfVersion;
-  };
-
-  meta = {
-    description = "Plugin for Dwarf Fortress / DFHack that improves various aspects of the game interface";
-    maintainers = with maintainers; [
-      Baughn
-      numinit
-    ];
-    license = licenses.mit;
-    platforms = platforms.linux;
-    homepage = "https://github.com/mifki/df-twbt";
-  };
-}
diff --git a/pkgs/games/dwarf-fortress/unfuck.nix b/pkgs/games/dwarf-fortress/unfuck.nix
deleted file mode 100644
index 9eceacb2e9e4..000000000000
--- a/pkgs/games/dwarf-fortress/unfuck.nix
+++ /dev/null
@@ -1,140 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-  libGL,
-  libsm,
-  SDL,
-  SDL_image,
-  SDL_ttf,
-  glew,
-  openal-soft,
-  ncurses,
-  glib,
-  gtk2,
-  gtk3,
-  libsndfile,
-  zlib,
-  dfVersion,
-  pkg-config,
-}:
-
-let
-  inherit (lib)
-    getAttr
-    hasAttr
-    licenses
-    maintainers
-    platforms
-    versionOlder
-    ;
-
-  unfuck-releases = {
-    "0.44.12" = {
-      unfuckRelease = "0.44.12";
-      owner = "svenstaro";
-      rev = "0.44.12";
-      hash = "sha256-f9vDe3Q3Vl2hFLCPSzYtqyv9rLKBKEnARZTu0MKaX88=";
-    };
-    "0.47.05" = {
-      unfuckRelease = "0.47.05-final";
-      owner = "cizra";
-      rev = "29fddba2ad92039b95d8873b9b05bbded7111fd0";
-      hash = "sha256-ogeHYvyaJMhU3yXMAS0XwJ/H/15H9iXNusnmcbfPWOo=";
-    };
-  };
-
-  release =
-    if hasAttr dfVersion unfuck-releases then
-      getAttr dfVersion unfuck-releases
-    else
-      throw "[unfuck] Unknown Dwarf Fortress version: ${dfVersion}";
-in
-
-stdenv.mkDerivation {
-  pname = "dwarf_fortress_unfuck";
-  version = release.unfuckRelease;
-
-  src = fetchFromGitHub {
-    repo = "dwarf_fortress_unfuck";
-    inherit (release) owner rev hash;
-  };
-
-  patches = lib.optionals (versionOlder release.unfuckRelease "0.47.05") [
-    (fetchpatch {
-      name = "fix-noreturn-returning.patch";
-      url = "https://github.com/svenstaro/dwarf_fortress_unfuck/commit/6dcfe5ae869fddd51940c6c37a95f7bc639f4389.patch";
-      hash = "sha256-b9eI3iR7dmFqCrktPyn6QJ9U2A/7LvfYRS+vE3BOaqk=";
-    })
-    (fetchpatch {
-      name = "use-the-glew-cmake-target.patch";
-      url = "https://github.com/svenstaro/dwarf_fortress_unfuck/commit/abd2961836ace8cf6277ceff997b02704c6edd7a.patch";
-      hash = "sha256-2VS/Mvhl6oLoMcH4x3hX9RO0VrHha8hhkdKwN0ZfUTs=";
-    })
-  ];
-
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)"
-
-    sed -i "1i #include <cstdint>" g_src/files.h
-  '';
-
-  cmakeFlags = [
-    "-DGTK2_GLIBCONFIG_INCLUDE_DIR=${glib.out}/lib/glib-2.0/include"
-    "-DGTK2_GDKCONFIG_INCLUDE_DIR=${gtk2.out}/lib/gtk-2.0/include"
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-  buildInputs = [
-    libsm
-    SDL
-    SDL_image
-    SDL_ttf
-    glew
-    openal-soft
-    ncurses
-    libsndfile
-    zlib
-    libGL
-  ]
-  # switched to gtk3 in 0.47.05
-  ++ (
-    if versionOlder release.unfuckRelease "0.47.05" then
-      [
-        gtk2
-      ]
-    else
-      [
-        gtk3
-      ]
-  );
-
-  # Don't strip unused symbols; dfhack hooks into some of them.
-  dontStrip = true;
-
-  installPhase = ''
-    install -D -m755 ../build/libgraphics.so $out/lib/libgraphics.so
-  '';
-
-  # Breaks dfhack because of inlining.
-  hardeningDisable = [ "fortify" ];
-
-  passthru = { inherit dfVersion; };
-
-  meta = {
-    description = "Unfucked multimedia layer for Dwarf Fortress";
-    homepage = "https://github.com/svenstaro/dwarf_fortress_unfuck";
-    license = licenses.free;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [
-      numinit
-      cizra
-    ];
-  };
-}
diff --git a/pkgs/games/dwarf-fortress/update.rb b/pkgs/games/dwarf-fortress/update.rb
deleted file mode 100755
index 5193fd78fe49..000000000000
--- a/pkgs/games/dwarf-fortress/update.rb
+++ /dev/null
@@ -1,655 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i ruby -p "ruby.withPackages (ps: with ps; [ curb nokogiri ])" nix-prefetch-git
-
-require 'set'
-require 'json'
-require 'uri'
-require 'shellwords'
-require 'erb'
-require 'rubygems'
-require 'curb'
-require 'nokogiri'
-
-# Performs a GET to an arbitrary address.
-# +url+:: the URL
-def get url, &block
-  curl = Curl::Easy.new(url) do |http|
-    http.follow_location = false
-    http.headers['User-Agent'] = 'nixpkgs dwarf fortress update bot'
-    yield http if block_given?
-  end
-
-  curl.perform
-  curl.body_str
-end
-
-# Performs a GET on the Github API.
-# +url+:: the relative URL to api.github.com
-def get_gh url, &block
-  ret = get URI.join('https://api.github.com/', url) do |http|
-    http.headers['Accept'] = 'application/vnd.github+json'
-    http.headers['Authorization'] = "Bearer #{ENV['GH_TOKEN']}" if ENV.include?('GH_TOKEN')
-    http.headers['X-GitHub-Api-Version'] = '2022-11-28'
-    yield http if block_given?
-  end
-  JSON.parse(ret, symbolize_names: true)
-end
-
-def normalize_keys hash
-  Hash[hash.map {
-    [
-      _1.to_s,
-      _2.is_a?(Hash) ? normalize_keys(_2) : _2
-    ]
-  }]
-end
-
-module Mergeable
-  # Merges this Mergeable with something else.
-  # +other+:: The other Mergeable.
-  def merge other
-    if !other
-      return self
-    end
-
-    if !other.is_a?(Mergeable) || self.members != other.members
-      raise "invalid right-hand operand for merge: #{other.members}"
-    end
-
-    hash = {}
-    self.members.each do |member|
-      if @@expensive && @@expensive.include?(member)
-        # Already computed
-        hash[member] = other[member] || self.send(member)
-      elsif self.send(member) && self.send(member).is_a?(Mergeable)
-        # Merge it
-        hash[member] = self.send(member).merge(other.send(member))
-      elsif self.send(member) && self.send(member).is_a?(Hash)
-        hash[member] = Hash[other.send(member).map {
-          [_1, self.send(member)[_1] && self.send(member)[_1].is_a?(Mergeable) ? self.send(member)[_1].merge(_2) : _2]
-        }]
-      else
-        # Compute it
-        hash[member] = other.send(member)
-      end
-    end
-    self.class.new(**hash)
-  end
-
-  # Marks some attributes as expensive.
-  def expensive *attrs
-    @@expensive ||= Set.new
-    attrs.each {@@expensive << _1}
-    self
-  end
-
-  # Materializes this object.
-  def materialize!
-    self.members.each do |name|
-      member = self.send(name)
-      if member.respond_to?(:materialize!)
-        member.materialize!
-      end
-      self[name] = member
-    end
-    self
-  end
-end
-
-module Versionable
-  # Parses the version.
-  def parsed_version
-    @version ||= Gem::Version.create(self.version.partition('-').first)
-  end
-
-  # Drops the last component of the version for chunking.
-  def major_version
-    @major_version ||= Gem::Version.create(self.parsed_version.canonical_segments[..-2].join('.'))
-  end
-
-  # Compares the major version.
-  def =~ other
-    self.major_version == other.major_version
-  end
-
-  # Negation of the above.
-  def !~ other
-    !(self =~ other)
-  end
-
-  # Compares two versions.
-  def <=> other
-    other.parsed_version <=> self.parsed_version
-  end
-end
-
-class DFUrl < Struct.new(:url, :output_hash, keyword_init: true)
-  include Mergeable
-  extend Mergeable
-
-  expensive :output_hash
-
-  # Converts this DFUrl to a hash.
-  def to_h
-    {
-      url: self.url,
-      outputHash: self.output_hash
-    }
-  end
-
-  # Returns or computes the output hash.
-  def output_hash
-    return super if super
-    self.output_hash = `nix-prefetch-url #{Shellwords.escape(self.url.to_s)} | xargs nix-hash --to-sri --type sha256`.strip
-    super
-  end
-
-  # Converts this DFUrl from a hash.
-  # +hash+:: The hash
-  def self.from_hash hash
-    DFUrl.new(
-      url: hash.fetch(:url),
-      output_hash: hash[:outputHash]
-    )
-  end
-end
-
-class DFGithub < Struct.new(:url, :revision, :output_hash, :ref_type, keyword_init: true)
-  include Mergeable
-  extend Mergeable
-
-  expensive :output_hash
-
-  # Converts this DFGithub to a hash.
-  def to_h
-    {
-      url: self.url,
-      revision: self.revision,
-      outputHash: self.output_hash
-    }.tap { _1[:refType] = self.ref_type if self.ref_type }
-  end
-
-  # Returns or computes the output hash.
-  def output_hash
-    return super if super
-    url = URI.parse(self.url.to_s)
-    if ENV['GH_TOKEN']
-      url.userinfo = ENV['GH_TOKEN']
-    end
-    self.output_hash = JSON.parse(`nix-prefetch-git --no-deepClone --fetch-submodules #{Shellwords.escape(url.to_s)} #{Shellwords.escape(self.revision.to_s)}`, symbolize_names: true).fetch(:hash)
-    super
-  end
-
-  # Converts a hash to a DFGithub.
-  # +hash+:: The hash
-  def self.from_hash hash
-    DFGithub.new(
-      url: hash.fetch(:url),
-      revision: hash.fetch(:revision),
-      output_hash: hash[:outputHash],
-      ref_type: hash[:refType]
-    )
-  end
-end
-
-class DFVersion < Struct.new(:version, :urls, keyword_init: true)
-  include Mergeable
-  extend Mergeable
-  include Versionable
-
-  # Converts a DFVersion to a hash.
-  def to_h
-    {
-      version: self.version,
-      urls: Hash[self.urls.map {
-        [_1, _2.to_h]
-      }]
-    }
-  end
-
-  # Converts a hash to a DFVersion.
-  # +hash+:: The hash
-  def self.from_hash hash
-    DFVersion.new(
-      version: hash.fetch(:version),
-      urls: Hash[hash.fetch(:urls).map {
-        [_1, DFUrl.from_hash(_2)]
-      }]
-    )
-  end
-
-  # Converts an HTML node to a DFVersion.
-  # +base+:: The base URL for DF downloads.
-  # +node+:: The HTML node
-  def self.from_node base, node
-    match = node.text.match(/DF\s+(\d+\.\d+(?:\.\d+)?)/)
-    if match
-      systems = {}
-      node.css('a').each do |a|
-        case a['href']
-        when /osx\.tar/ then systems[:darwin] = DFUrl.new(url: URI.join(base, a['href']).to_s)
-        when /linux\.tar/ then systems[:linux] = DFUrl.new(url: URI.join(base, a['href']).to_s)
-        end
-      end
-
-      if systems.empty?
-        nil
-      else
-        DFVersion.new(version: match[1], urls: systems)
-      end
-    else
-      nil
-    end
-  end
-
-  # Returns all DFVersions from the download page.
-  # +cutoff+:: The minimum version
-  def self.all cutoff:
-    cutoff = Gem::Version.create(cutoff)
-
-    base = 'https://www.bay12games.com/dwarves/'
-    res = get URI.join(base, 'older_versions.html')
-    parsed = Nokogiri::HTML(res)
-
-    # Figure out which versions we care about.
-    parsed.css('p.menu').map {DFVersion.from_node(base, _1)}.select {
-      _1 && _1.parsed_version >= cutoff
-    }.sort.chunk {
-      _1.major_version
-    }.map {|*, versions|
-      versions.max_by {_1.parsed_version}
-    }.to_a
-  end
-end
-
-class DFHackVersion < Struct.new(:version, :git, :xml_rev, keyword_init: true)
-  include Mergeable
-  extend Mergeable
-  include Versionable
-
-  expensive :xml_rev
-
-  # Returns the download URL.
-  def git
-    return super if super
-    self.git = DFGithub.new(
-      url: "https://github.com/DFHack/dfhack.git",
-      revision: self.version
-    )
-    super
-  end
-
-  # Converts this DFHackVersion to a hash.
-  def to_h
-    {
-      version: self.version,
-      git: self.git.to_h,
-      xmlRev: self.xml_rev,
-    }
-  end
-
-  # Returns the revision number in the version. Defaults to 0.
-  def rev
-    return @rev if @rev
-    rev = self.version.match(/-r([\d\.]+)\z/)
-    @rev = rev[1].to_f if rev
-    @rev ||= 0
-    @rev
-  end
-
-  # Returns the XML revision, fetching it if necessary.
-  def xml_rev
-    return super if super
-    url = "repos/dfhack/dfhack/contents/library/xml?ref=#{URI.encode_uri_component(self.git.revision)}"
-    body = get_gh url
-    self.xml_rev = body.fetch(:sha)
-    super
-  end
-
-  # Compares two DFHack versions.
-  # +other+:: the other dfhack version
-  def <=> other
-    ret = super
-    ret = other.rev <=> self.rev if ret == 0
-    ret
-  end
-
-  # Returns a version from a hash.
-  # +hash+:: the hash
-  def self.from_hash hash
-    DFHackVersion.new(
-      version: hash.fetch(:version),
-      git: DFGithub.from_hash(hash.fetch(:git)),
-      xml_rev: hash[:xmlRev]
-    )
-  end
-
-  # Returns a release from a github object.
-  # +github_obj+:: The github object. Returns null for prereleases.
-  def self.from_github github_obj
-    if github_obj.fetch(:prerelease)
-      return nil
-    end
-    version = github_obj.fetch(:tag_name)
-    DFHackVersion.new(version: version)
-  end
-
-  # Returns all dfhack versions.
-  # +cutoff+:: The cutoff version.
-  def self.all cutoff:
-    cutoff = Gem::Version.create(cutoff)
-    ret = {}
-    (1..).each do |page|
-      url = "repos/dfhack/dfhack/releases?per_page=100&page=#{page}"
-      releases = get_gh url
-
-      releases.each do |release|
-        release = DFHackVersion.from_github(release)
-        if release && release.parsed_version >= cutoff
-          ret[release.major_version] ||= {}
-          ret[release.major_version][release.parsed_version] ||= []
-          ret[release.major_version][release.parsed_version] << release
-        end
-      end
-
-      break if releases.length < 1
-    end
-
-    ret.each do |_, dfhack_major_versions|
-      dfhack_major_versions.each do |_, dfhack_minor_versions|
-        dfhack_minor_versions.sort!
-      end
-    end
-
-    ret
-  end
-end
-
-class DFWithHackVersion < Struct.new(:df, :hack, keyword_init: true)
-  include Mergeable
-  extend Mergeable
-
-  # Converts this DFWithHackVersion to a hash.
-  def to_h
-    {
-      df: self.df.to_h,
-      hack: self.hack.to_h
-    }
-  end
-
-  # Converts a hash to a DFWithHackVersion.
-  # +hash+:: the hash to convert
-  def self.from_hash hash
-    DFWithHackVersion.new(
-      df: DFVersion.from_hash(hash.fetch(:df)),
-      hack: DFHackVersion.from_hash(hash.fetch(:hack))
-    )
-  end
-end
-
-class DFWithHackVersions < Struct.new(:latest, :versions, keyword_init: true)
-  include Mergeable
-  extend Mergeable
-
-  # Initializes this DFWithHackVersions.
-  def initialize *args, **kw
-    super *args, **kw
-    self.latest ||= {}
-    self.versions ||= {}
-  end
-
-  # Converts this DFWithHackVersions to a hash.
-  def to_h
-    {
-      latest: self.latest,
-      versions: Hash[self.versions.map {
-        [_1.to_s, _2.to_h]
-      }]
-    }
-  end
-
-  # Loads this DFWithHackVersions.
-  # +cutoff+:: The minimum version to load.
-  def load! cutoff:
-    df_versions = DFVersion.all(cutoff: cutoff)
-    dfhack_versions = DFHackVersion.all(cutoff: cutoff)
-
-    df_versions.each do |df_version|
-      latest_dfhack_version = nil
-      corresponding_dfhack_versions = dfhack_versions.dig(df_version.major_version, df_version.parsed_version)
-      if corresponding_dfhack_versions
-        latest_dfhack_version = corresponding_dfhack_versions.first
-      end
-
-      if latest_dfhack_version
-        df_version.urls.each do |platform, url|
-          if !self.latest[platform] || df_version.parsed_version > Gem::Version.create(self.latest[platform])
-            self.latest[platform] = df_version.version
-          end
-        end
-        self.versions[df_version.version] = DFWithHackVersion.new(df: df_version, hack: latest_dfhack_version)
-      end
-    end
-
-    self.materialize!
-    self
-  end
-
-  # Converts a hash to a DFWithHackVersions.
-  # +hash+:: The hash
-  def self.from_hash hash
-    DFWithHackVersions.new(
-      latest: hash.fetch(:latest),
-      versions: Hash[hash.fetch(:versions).map {
-        [_1.to_s, DFWithHackVersion.from_hash(_2)]
-      }]
-    )
-  end
-end
-
-class Therapist < Struct.new(:version, :max_df_version, :git, keyword_init: true)
-  include Mergeable
-  extend Mergeable
-  include Versionable
-
-  expensive :max_df_version
-
-  # Converts this Therapist instance to a hash.
-  def to_h
-    {
-      version: self.version,
-      maxDfVersion: self.max_df_version,
-      git: self.git.to_h
-    }
-  end
-
-  # Returns the max supported DF version.
-  def max_df_version
-    return super if super
-    url = "repos/Dwarf-Therapist/Dwarf-Therapist/contents/share/memory_layouts/linux?ref=#{URI.encode_uri_component(self.git.revision)}"
-    body = get_gh url
-
-    # Figure out the max supported memory layout.
-    max_version = nil
-    max_version_str = nil
-    body.each do |item|
-      name = item[:name] || ""
-      match = name.match(/\Av(?:0\.)?(\d+\.\d+)-classic_linux\d*\.ini/)
-      if match
-        version = Gem::Version.create(match[1])
-        if !max_version || version > max_version
-          max_version = version
-          max_version_str = match[1]
-        end
-      end
-    end
-
-    self.max_df_version = max_version_str
-
-    super
-  end
-
-  # Returns a Github URL.
-  def git
-    return super if super
-    self.git = DFGithub.new(
-      url: "https://github.com/Dwarf-Therapist/Dwarf-Therapist.git",
-      revision: 'v' + self.version
-    )
-    super
-  end
-
-  # Loads this therapist instance from Github.
-  def load!
-    latest = self.class.latest
-    self.version = latest.version
-    self.max_df_version = latest.max_df_version
-    self.git = latest.git
-    self.materialize!
-    self
-  end
-
-  # Loads a hash into this Therapist instance.
-  # +hash+: the hash
-  def self.from_hash hash
-    Therapist.new(
-      version: hash.fetch(:version),
-      max_df_version: hash[:maxDfVersion],
-      git: DFGithub.from_hash(hash.fetch(:git))
-    )
-  end
-
-  # Returns a release from a github object.
-  # +github_obj+:: The github object. Returns null for prereleases.
-  def self.from_github github_obj
-    if github_obj.fetch(:prerelease)
-      return nil
-    end
-
-    version = github_obj.fetch(:tag_name)
-    match = version.match(/\Av([\d\.]+)\z/)
-    if match
-      Therapist.new(version: match[1])
-    else
-      nil
-    end
-  end
-
-  # Returns the latest Therapist version.
-  def self.latest
-    url = "repos/Dwarf-Therapist/Dwarf-Therapist/releases"
-    releases = get_gh url
-
-    releases.each do |release|
-      release = Therapist.from_github(release)
-      if release
-        return release
-      end
-    end
-
-    nil
-  end
-end
-
-class DFLock < Struct.new(:game, :therapist, keyword_init: true)
-  include Mergeable
-  extend Mergeable
-
-  # Initializes this DFLock.
-  def initialize *args, **kw
-    super *args, **kw
-    self.game ||= DFWithHackVersions.new
-    self.therapist ||= Therapist.new
-  end
-
-  # Converts this DFLock to a hash.
-  def to_h
-    {
-      game: self.game.to_h,
-      therapist: self.therapist.to_h
-    }
-  end
-
-  # Returns an array containing all versions.
-  def all_versions
-    [self.game.versions.keys.lazy.map {"DF #{_1}"}.first] + ["DT #{self.therapist.version}"]
-  end
-
-  # Loads this DFLock.
-  # +cutoff+:: The minimum DF version to load.
-  def load! cutoff:
-    self.game.load! cutoff: cutoff
-    self.therapist.load!
-  end
-
-  # Converts a hash to a DFLock.
-  # +hash+:: The hash
-  def self.from_hash hash
-    DFLock.new(
-      game: DFWithHackVersions.from_hash(hash.fetch(:game)),
-      therapist: Therapist.from_hash(hash.fetch(:therapist))
-    )
-  end
-end
-
-# 0.43 and below has a broken dfhack.
-new_df_lock = DFLock.new
-new_df_lock.load! cutoff: '0.44'
-
-# DF 0.47.05 needs the maintained r9 branch rather than the upstream r8 tag.
-new_df_lock.game.versions.fetch('0.47.05').hack = DFHackVersion.new(
-  version: '0.47.05-r9',
-  git: DFGithub.new(
-    url: 'https://github.com/cizra/dfhack.git',
-    revision: 'd61235c5ad8f9de506c9f68f54680b1bbd3b7a96',
-    output_hash: 'sha256-StyOYmBw1EenxyuiPvn+eU/o3YHAvguVXaScU4Fh75M=',
-    ref_type: 'rev'
-  ),
-  xml_rev: '172b218857ef6b02cb9106d72052392f521bcc8f'
-)
-
-df_lock_file = File.join(__dir__, 'df.lock.json')
-df_lock, df_lock_json = if File.file?(df_lock_file)
-                          json = JSON.parse(File.read(df_lock_file), symbolize_names: true)
-                          [DFLock.from_hash(json), json]
-                        else
-                          [DFLock.new, {}]
-                        end
-
-new_df_lock_json = df_lock.merge(new_df_lock).to_h
-json = JSON.pretty_generate(new_df_lock_json)
-json << "\n"
-STDERR.puts json
-File.write(df_lock_file, json)
-
-# See if there were any changes.
-changed_paths = []
-if normalize_keys(df_lock_json) != normalize_keys(new_df_lock_json)
-  all_old_versions = df_lock.all_versions
-  all_new_versions = new_df_lock.all_versions
-  just_old_versions = all_old_versions - all_new_versions
-  just_new_versions = all_new_versions - all_old_versions
-  changes = just_old_versions.zip(just_new_versions)
-
-  template = ERB.new(<<-EOF, trim_mode: '<>-')
-dwarf-fortress-packages: <%= changes.map {|old, new| '%s -> %s' % [old, new]}.join('; ') %>
-
-Performed the following automatic DF updates:
-
-<% changes.each do |old, new| %>
-- <%= old -%> -> <%= new -%>
-<% end %>
-EOF
-
-  changed_paths << {
-    attrPath: 'dwarf-fortress-packages',
-    oldVersion: just_old_versions.join('; '),
-    newVersion: just_new_versions.join('; '),
-    files: [
-      File.realpath(df_lock_file)
-    ],
-    commitMessage: template.result(binding)
-  }
-end
-
-STDOUT.puts JSON.pretty_generate(changed_paths)
diff --git a/pkgs/games/dwarf-fortress/wrapper/default.nix b/pkgs/games/dwarf-fortress/wrapper/default.nix
deleted file mode 100644
index e7b7e655730d..000000000000
--- a/pkgs/games/dwarf-fortress/wrapper/default.nix
+++ /dev/null
@@ -1,305 +0,0 @@
-{
-  stdenv,
-  lib,
-  buildEnv,
-  replaceVars,
-  makeWrapper,
-  runCommand,
-  coreutils,
-  gawk,
-  dwarf-fortress,
-  dwarf-therapist,
-  SDL2_mixer,
-  enableDFHack ? false,
-  dfhack,
-  enableSoundSense ? false,
-  soundSense,
-  jre,
-  expect,
-  xvfb-run,
-  writeText,
-  enableStoneSense ? enableDFHack,
-  enableTWBT ? false,
-  twbt,
-  themes ? { },
-  theme ? null,
-  extraPackages ? [ ],
-  # General config options:
-  enableIntro ? true,
-  enableTruetype ? null, # defaults to 24, see init.txt
-  enableFPS ? false,
-  enableTextMode ? false,
-  enableSound ? true,
-  # An attribute set of settings to override in data/init/*.txt.
-  # For example, `init.FOO = true;` is translated to `[FOO:YES]` in init.txt
-  settings ? { },
-  # TODO world-gen.txt, interface.txt require special logic
-}:
-
-let
-  dfhack' = dfhack.override {
-    inherit enableStoneSense;
-  };
-
-  isAtLeast50 = dwarf-fortress.baseVersion >= 50;
-
-  # If TWBT is null or the dfVersion is wrong, it isn't supported (for example, on version 50).
-  enableTWBT' = enableTWBT && twbt != null && (twbt.dfVersion or null) == dwarf-fortress.version;
-
-  ptheme = if builtins.isString theme then builtins.getAttr theme themes else theme;
-
-  baseEnv = buildEnv {
-    name = "dwarf-fortress-base-env-${dwarf-fortress.dfVersion}";
-
-    # These are in inverse order for first packages to override the next ones.
-    paths =
-      extraPackages
-      ++ lib.optional (theme != null) ptheme
-      ++ lib.optional enableDFHack dfhack'
-      ++ lib.optional enableSoundSense soundSense
-      ++ lib.optionals enableTWBT' [
-        twbt.lib
-        twbt.art
-      ]
-      ++ [ dwarf-fortress ];
-
-    ignoreCollisions = true;
-  };
-
-  settings' = lib.recursiveUpdate {
-    init = {
-      PRINT_MODE =
-        if enableTextMode then
-          "TEXT"
-        else if enableTWBT' then
-          "TWBT"
-        else if stdenv.hostPlatform.isDarwin then
-          "STANDARD" # https://www.bay12games.com/dwarves/mantisbt/view.php?id=11680
-        else
-          null;
-      INTRO = enableIntro;
-      TRUETYPE = enableTruetype;
-      FPS = enableFPS;
-      SOUND = enableSound;
-    };
-  } settings;
-
-  forEach = attrs: f: lib.concatStrings (lib.mapAttrsToList f attrs);
-
-  toTxt =
-    v:
-    if lib.isBool v then
-      if v then "YES" else "NO"
-    else if lib.isInt v then
-      toString v
-    else if lib.isString v then
-      v
-    else
-      throw "dwarf-fortress: unsupported configuration value ${toString v}";
-
-  config =
-    runCommand "dwarf-fortress-config"
-      {
-        nativeBuildInputs = [
-          gawk
-          makeWrapper
-        ];
-      }
-      (
-        ''
-          mkdir -p $out/data/init
-
-          edit_setting() {
-            v=''${v//'&'/'\&'}
-            if [ -f "$out/$file" ]; then
-              if ! gawk -i inplace -v RS='\r?\n' '
-                { n += sub("\\[" ENVIRON["k"] ":[^]]*\\]", "[" ENVIRON["k"] ":" ENVIRON["v"] "]"); print }
-                END { exit(!n) }
-              ' "$out/$file"; then
-                echo "error: no setting named '$k' in $out/$file" >&2
-                exit 1
-              fi
-            else
-              echo "warning: no file $out/$file; cannot edit" >&2
-            fi
-          }
-        ''
-        + forEach settings' (
-          file: kv:
-          ''
-            file=data/init/${lib.escapeShellArg file}.txt
-            if [ -f "${baseEnv}/$file" ]; then
-              cp "${baseEnv}/$file" "$out/$file"
-            else
-              echo "warning: no file ${baseEnv}/$file; cannot copy" >&2
-            fi
-          ''
-          + forEach kv (
-            k: v:
-            lib.optionalString (v != null) ''
-              export k=${lib.escapeShellArg k} v=${lib.escapeShellArg (toTxt v)}
-              edit_setting
-            ''
-          )
-        )
-        + lib.optionalString enableDFHack ''
-          mkdir -p $out/hack
-
-          # Patch the MD5
-          orig_md5=$(< "${dwarf-fortress}/hash.md5.orig")
-          patched_md5=$(< "${dwarf-fortress}/hash.md5")
-          input_file="${dfhack'}/hack/symbols.xml"
-          output_file="$out/hack/symbols.xml"
-
-          echo "[DFHack Wrapper] Fixing Dwarf Fortress MD5:"
-          echo "  Input:   $input_file"
-          echo "  Search:  $orig_md5"
-          echo "  Output:  $output_file"
-          echo "  Replace: $patched_md5"
-
-          substitute "$input_file" "$output_file" --replace-fail "$orig_md5" "$patched_md5"
-        ''
-      );
-
-  # This is a separate environment because the config files to modify may come
-  # from any of the paths in baseEnv.
-  env = buildEnv {
-    name = "dwarf-fortress-env-${dwarf-fortress.dfVersion}";
-    paths = [
-      config
-      baseEnv
-    ];
-    ignoreCollisions = true;
-  };
-in
-
-lib.throwIf (enableTWBT' && !enableDFHack) "dwarf-fortress: TWBT requires DFHack to be enabled"
-  lib.throwIf
-  (enableStoneSense && !enableDFHack)
-  "dwarf-fortress: StoneSense requires DFHack to be enabled"
-  lib.throwIf
-  (enableTextMode && enableTWBT')
-  "dwarf-fortress: text mode and TWBT are mutually exclusive"
-
-  stdenv.mkDerivation
-  {
-    pname = "dwarf-fortress";
-    version = dwarf-fortress.dfVersion;
-
-    dfInit = replaceVars ./dwarf-fortress-init.in {
-      inherit env;
-      stdenv_shell = "${stdenv.shell}";
-      cp = "${coreutils}/bin/cp";
-      rm = "${coreutils}/bin/rm";
-      ln = "${coreutils}/bin/ln";
-      cat = "${coreutils}/bin/cat";
-      mkdir = "${coreutils}/bin/mkdir";
-      printf = "${coreutils}/bin/printf";
-      uname = "${coreutils}/bin/uname";
-      SDL2_mixer = "${SDL2_mixer}/lib/libSDL2_mixer.so";
-    };
-
-    runDF = ./dwarf-fortress.in;
-    runSoundSense = ./soundSense.in;
-
-    passthru = {
-      inherit
-        dwarf-fortress
-        dwarf-therapist
-        twbt
-        env
-        ;
-      dfhack = dfhack';
-    };
-
-    dontUnpack = true;
-    dontBuild = true;
-    preferLocalBuild = true;
-    installPhase = ''
-      mkdir -p $out/bin
-
-      substitute $runDF $out/bin/dwarf-fortress \
-        --subst-var-by stdenv_shell ${stdenv.shell} \
-        --subst-var-by dfExe ${dwarf-fortress.exe} \
-        --subst-var dfInit
-      chmod 755 $out/bin/dwarf-fortress
-    ''
-    + lib.optionalString enableDFHack ''
-      substitute $runDF $out/bin/dfhack \
-        --subst-var-by stdenv_shell ${stdenv.shell} \
-        --subst-var-by dfExe dfhack \
-        --subst-var dfInit
-      chmod 755 $out/bin/dfhack
-    ''
-    + lib.optionalString enableSoundSense ''
-      substitute $runSoundSense $out/bin/soundsense \
-        --subst-var-by stdenv_shell ${stdenv.shell} \
-        --subst-var-by jre ${jre} \
-        --subst-var dfInit
-      chmod 755 $out/bin/soundsense
-    '';
-
-    doInstallCheck = stdenv.hostPlatform.isLinux;
-    nativeInstallCheckInputs = lib.optionals stdenv.hostPlatform.isLinux [
-      expect
-      xvfb-run
-    ];
-
-    installCheckPhase =
-      let
-        commonExpectStatements = ''
-          expect "Loading bindings from data/init/interface.txt"
-        '';
-        dfHackExpectScript = writeText "dfhack-test.exp" (
-          ''
-            spawn env NIXPKGS_DF_OPTS=debug xvfb-run $env(out)/bin/dfhack
-          ''
-          + commonExpectStatements
-          + ''
-            expect "DFHack is ready. Have a nice day!"
-            expect "DFHack version ${dfhack'.version}"
-            expect "\[DFHack\]#"
-            send -- "lua print(os.getenv('out'))\r"
-            expect "$env(out)"
-            # Don't send 'die' here; just exit. Some versions of dfhack crash on exit.
-            exit 0
-          ''
-        );
-        vanillaExpectScript =
-          fmod:
-          writeText "vanilla-test.exp" (
-            ''
-              spawn env NIXPKGS_DF_OPTS=debug,${lib.optionalString fmod "fmod"} xvfb-run $env(out)/bin/dwarf-fortress
-            ''
-            + commonExpectStatements
-            + ''
-              exit 0
-            ''
-          );
-      in
-      ''
-        export HOME="$(mktemp -dt dwarf-fortress.XXXXXX)"
-      ''
-      + lib.optionalString enableDFHack ''
-        expect ${dfHackExpectScript} | tr -d '\r'
-        df_home="$(find ~ -name "df_*" | head -n1)"
-        test -f "$df_home/dfhack"
-      ''
-      + lib.optionalString isAtLeast50 ''
-        expect ${vanillaExpectScript true} | tr -d '\r'
-        df_home="$(find ~ -name "df_*" | head -n1)"
-        test ! -f "$df_home/dfhack"
-        test -f "$df_home/libfmod_plugin.so"
-      ''
-      + ''
-        expect ${vanillaExpectScript false} | tr -d '\r'
-        df_home="$(find ~ -name "df_*" | head -n1)"
-        test ! -f "$df_home/dfhack"
-        test ! -f "$df_home/libfmod_plugin.so"
-      ''
-      + ''
-        test -d "$df_home/data"
-      '';
-
-    inherit (dwarf-fortress) meta;
-  }
diff --git a/pkgs/games/dwarf-fortress/wrapper/dwarf-fortress-init.in b/pkgs/games/dwarf-fortress/wrapper/dwarf-fortress-init.in
deleted file mode 100644
index 278186a02949..000000000000
--- a/pkgs/games/dwarf-fortress/wrapper/dwarf-fortress-init.in
+++ /dev/null
@@ -1,192 +0,0 @@
-#!@stdenv_shell@ -e
-set -euo pipefail
-shopt -s extglob
-
-export NIXPKGS_DF_ENV="@env@"
-
-### BEGIN: Default DF options
-declare -A _NIXPKGS_DF_OPTS
-_NIXPKGS_DF_OPTS[fmod]=0    # Don't use fmod by default.
-_NIXPKGS_DF_OPTS[debug]=0   # No debugging output by default.
-### END: Default DF options
-
-# Read NIXPKGS_DF_OPTS.
-if [[ ! -v NIXPKGS_DF_OPTS ]]; then
-  NIXPKGS_DF_OPTS=''
-fi
-IFS=',' read -ra options <<< "$NIXPKGS_DF_OPTS"
-for option in ${options[@]+"${options[@]}"}; do
-  key="${option%=*}"
-  value="${option##*=}"
-  if [ -n "$key" ]; then
-    if [ -z "$value" ] || [ "$key" == "$value" ]; then
-      value=1
-    fi
-    _NIXPKGS_DF_OPTS["$key"]="$value"
-  fi
-done
-
-# Rebuild the canonical option string from the read options.
-NIXPKGS_DF_OPTS=''
-for key in "${!_NIXPKGS_DF_OPTS[@]}"; do
-  value="${_NIXPKGS_DF_OPTS["${key}"]}"
-  NIXPKGS_DF_OPTS="$NIXPKGS_DF_OPTS$key=$value,"
-done
-NIXPKGS_DF_OPTS="${NIXPKGS_DF_OPTS%,}"
-
-# Echoes a log.
-# $@: log messages
-log() {
-  for msg in "$@"; do
-    echo "[nixpkgs] $msg" >&2
-  done
-}
-
-# Echoes a log if NIXPKGS_DF_OPTS includes debug.
-# $@: log messages
-debug() {
-  if [ "${_NIXPKGS_DF_OPTS[debug]}" -ne 0 ]; then
-    log "$@"
-  fi
-}
-
-# Updates a path in $NIXPKGS_DF_HOME from $NIXPKGS_DF_ENV.
-# $1: The environment path.
-update_path() {
-  local path="$1"
-  local orig="$NIXPKGS_DF_ENV/$path"
-  local final="$NIXPKGS_DF_HOME/$path"
-
-  # If user has replaced these data directories, let them stay.
-  @mkdir@ -p "$(dirname -- "$final")"
-  if [ ! -e "$final" ] || [ -L "$final" ]; then
-    debug "Linking: $final -> $orig"
-    @rm@ -f "$final"
-    @ln@ -s "$orig" "$final"
-  else
-    debug "Not updating: $final"
-  fi
-}
-
-# Cleans up a path in $NIXPKGS_DF_HOME that may or may not be in $NIXPKGS_DF_ENV.
-# $1: The environment path.
-cleanup_path() {
-  local path="$1"
-  local final="$NIXPKGS_DF_HOME/$path"
-
-  # Let them stay if not a link.
-  if [ ! -e "$final" ] || [ -L "$final" ]; then
-    debug "Cleaning up: $final"
-    @rm@ -f "$final"
-  else
-    debug "Not cleaning: $final"
-  fi
-}
-
-# Force copies a path in $NIXPKGS_DF_HOME that may or may not be in $NIXPKGS_DF_ENV.
-# $1: The environment path.
-forcecopy_path() {
-  local path="$1"
-
-  if [ -z "$NIXPKGS_DF_ENV" ] || [ -z "$path" ]; then
-    # Avoid producing "/" for any `rm -rf`
-    return
-  fi
-
-  local orig="$NIXPKGS_DF_ENV/$path"
-  local final="$NIXPKGS_DF_HOME/$path"
-
-  if [ -e "$orig" ]; then
-    debug "Force copying: $orig -> $final"
-    @mkdir@ -p "$(dirname -- "$final")"
-    @rm@ -rf "$final"
-    @cp@ -rL --no-preserve=all "$orig" "$final"
-  else
-    debug "Removing: $final"
-    @rm@ -rf "$final"
-  fi
-}
-
-# Runs the final executable. Expects NIXPKGS_DF_HOME and NIXPKGS_DF_EXE to be set.
-go() {
-  cd "$NIXPKGS_DF_HOME"
-  debug "Executing: $NIXPKGS_DF_HOME/$NIXPKGS_DF_EXE"
-
-  # Only mess with the library paths if we're starting Dwarf Fortress (not Soundsense).
-  if [ "$NIXPKGS_DF_GAME" -eq 1 ]; then
-    # Handle library paths on Darwin.
-    if [ "$NIXPKGS_DF_PLATFORM" == df_osx ]; then
-      if [ "${NIXPKGS_DF_PLATFORM_REV%%.*}" -ge 11 ]; then
-        export DYLD_LIBRARY_PATH="$NIXPKGS_DF_ENV/libs"
-        export DYLD_FRAMEWORK_PATH="$NIXPKGS_DF_ENV/libs"
-      else
-        export DYLD_FALLBACK_LIBRARY_PATH="$NIXPKGS_DF_ENV/libs"
-        export DYLD_FALLBACK_FRAMEWORK_PATH="$NIXPKGS_DF_ENV/libs"
-      fi
-    fi
-
-    if [ "$NIXPKGS_DF_PLATFORM" == df_linux ]; then
-      # We have to preload the audio plugin for audio to work. See Nix Pill #12 for this pattern:
-      # https://nixos.org/guides/nix-pills/12-inputs-design-pattern.html
-      if [ "${_NIXPKGS_DF_OPTS[fmod]}" -eq 0 ] && [ -f "$NIXPKGS_DF_HOME/libfmod.so.13" ]; then
-        export LD_PRELOAD="$NIXPKGS_DF_HOME/libfmod.so.13${LD_PRELOAD:+:}${LD_PRELOAD:-}"
-      else
-        export LD_PRELOAD="@SDL2_mixer@${LD_PRELOAD:+:}${LD_PRELOAD:-}"
-      fi
-    fi
-  fi
-
-  # If we make it past here, we want to log.
-  # shellcheck disable=SC2093
-  exec -a "$NIXPKGS_DF_EXE" "$NIXPKGS_DF_HOME/$NIXPKGS_DF_EXE" "$@"
-  log "Execution of $NIXPKGS_DF_HOME/$NIXPKGS_DF_EXE failed!"
-  exit 1
-}
-
-# Figure out the Dwarf Fortress directory (df_linux or df_osx).
-os_name="$(@uname@)"
-if [ "$os_name" == Linux ]; then
-  export NIXPKGS_DF_PLATFORM="df_linux"
-elif [ "$os_name" == Darwin ]; then
-  export NIXPKGS_DF_PLATFORM="df_osx"
-else
-  log "Unknown platform: $os_name"
-  exit 1
-fi
-export NIXPKGS_DF_PLATFORM_REV="$(@uname@ -r)"
-
-if [[ -v DF_DIR ]] && [ -n "$DF_DIR" ] && { [[ ! -v NIXPKGS_DF_HOME ]] || [ -z "$NIXPKGS_DF_HOME" ]; }; then
-  # Compatibility for users that were using DF_DIR, since the dfhack script clobbers this variable.
-  export NIXPKGS_DF_HOME="$DF_DIR"
-fi
-
-if [[ ! -v NIXPKGS_DF_HOME ]] || [ -z "$NIXPKGS_DF_HOME" ]; then
-  export NIXPKGS_DF_HOME="${XDG_DATA_HOME:-$HOME/.local/share}/$NIXPKGS_DF_PLATFORM"
-fi
-
-# Compatibility.
-export DF_DIR="$NIXPKGS_DF_HOME"
-
-@mkdir@ -p "$NIXPKGS_DF_HOME"
-
-@cat@ <<EOF >&2
-/------------------------------------------------------------------------------\\
-| Hello from the nixpkgs Dwarf Fortress wrapper!                               |
-|                                                                              |
-| Using the following Dwarf Fortress overlay directory as NIXPKGS_DF_HOME:     |
-| $(@printf@ '% -76s' "$NIXPKGS_DF_HOME") |
-|                                                                              |
-| If you make any changes in it, don't forget to clean it when updating the    |
-| game version! We detect changes if data directories are symbolic links.      |
-|                                                                              |
-| Even though we do our best on our own, this script may miss some. Submit a   |
-| pull request if there are any that become a problem.                         |
-|                                                                              |
-| We started with the following nixpkgs launch options as NIXPKGS_DF_OPTS:     |
-| $(@printf@ '% -76s' "$NIXPKGS_DF_OPTS") |
-|                                                                              |
-| If you want to try fmod over SDL_mixer, set NIXPKGS_DF_OPTS=fmod.            |
-\\------------------------------------------------------------------------------/
-EOF
-
-cd "$NIXPKGS_DF_ENV"
diff --git a/pkgs/games/dwarf-fortress/wrapper/dwarf-fortress.in b/pkgs/games/dwarf-fortress/wrapper/dwarf-fortress.in
deleted file mode 100644
index fd94d84be373..000000000000
--- a/pkgs/games/dwarf-fortress/wrapper/dwarf-fortress.in
+++ /dev/null
@@ -1,67 +0,0 @@
-#!@stdenv_shell@ -e
-
-export NIXPKGS_DF_EXE="@dfExe@"
-export NIXPKGS_DF_GAME=1
-source @dfInit@
-
-# All potential important files in DF 50 and below.
-for path in dwarfort dwarfort.exe df *.so* libs raw data/init/* data/!(init|index|announcement); do
-  force_delete=0
-  if [[ "$path" == *fmod*.so* ]] && [ "${_NIXPKGS_DF_OPTS[fmod]}" -eq 0 ]; then
-    # Delete fmod plugins if we're using SDL_mixer.
-    force_delete=1
-  elif [[ "$path" == *mixer*.so* ]] && [ "${_NIXPKGS_DF_OPTS[fmod]}" -ne 0 ]; then
-    # Delete SDL_mixer plugins if we're using fmod.
-    force_delete=1
-  fi
-
-  if [ -e "$path" ] && [ "$force_delete" -eq 0 ]; then
-    update_path "$path"
-  else
-    cleanup_path "$path"
-  fi
-done
-
-# These need to be copied due to read only flags on older versions of DF.
-for path in index announcement help dipscript; do
-  forcecopy_path "data/$path"
-done
-
-# If we're switching back from dfhack to vanilla, cleanup all dfhack
-# links so Dwarf Fortress doesn't autoload its leftover libdfhooks.so.
-# Otherwise, populate them.
-dfhack_files=(
-  dfhack
-  dfhack-run
-  .dfhackrc
-  libdfhooks.so
-  dfhack-config/default
-  dfhack-config/init
-  dfhooks_*.ini
-  hack/*
-  stonesense/*
-  *.init *.init-example
-)
-
-# May be stale top-level libdfhooks_*.so symlinks in $NIXPKGS_DF_HOME, fix them
-shopt -s nullglob
-for stale in "$NIXPKGS_DF_HOME"/libdfhooks_*.so; do
-  dfhack_files+=( "${stale##*/}" )
-done
-shopt -u nullglob
-
-if [ "${NIXPKGS_DF_EXE##*/}" == dfhack ]; then
-  for i in "${dfhack_files[@]}"; do
-    if [ -e "$i" ]; then
-      update_path "$i"
-    else
-      cleanup_path "$i"
-    fi
-  done
-else
-  for i in "${dfhack_files[@]}"; do
-    cleanup_path "$i"
-  done
-fi
-
-go "$@"
diff --git a/pkgs/games/dwarf-fortress/wrapper/soundSense.in b/pkgs/games/dwarf-fortress/wrapper/soundSense.in
deleted file mode 100644
index 09f74c71a4ea..000000000000
--- a/pkgs/games/dwarf-fortress/wrapper/soundSense.in
+++ /dev/null
@@ -1,11 +0,0 @@
-#!@stdenv_shell@ -e
-
-export NIXPKGS_DF_EXE="soundsense/soundSense.sh"
-export NIXPKGS_DF_GAME=0
-source @dfInit@
-
-for path in soundsense/*; do
-  update_path "$path"
-done
-
-JDK_JAVA_OPTIONS='--add-opens=java.xml/com.sun.org.apache.xerces.internal.parsers=ALL-UNNAMED' PATH="@jre@/bin:$PATH" go "$@"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6a01f39b8827..4c191a4bd1d7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9324,9 +9324,9 @@ with pkgs;
 
   ddnet-server = ddnet.override { buildClient = false; };
 
-  dwarf-fortress-packages = recurseIntoAttrs (callPackage ../games/dwarf-fortress { });
+  dwarf-fortress-packages = recurseIntoAttrs (callPackage ../by-name/dw/dwarf-fortress { });
 
-  inherit (dwarf-fortress-packages) dwarf-fortress dwarf-fortress-full dwarf-therapist;
+  inherit (dwarf-fortress-packages) dwarf-fortress-full dwarf-therapist;
 
   dfhack = dwarf-fortress-packages.dwarf-fortress-full;
 
