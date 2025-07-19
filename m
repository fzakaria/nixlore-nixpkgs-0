From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: remove outdated conditional logic
Date: Sat, 19 Jul 2025 22:31:34 +0000
Message-ID: <426524.r3035598081@nixpkgs.nixlore.dev>
In-Reply-To: <426524@nixpkgs.nixlore.dev>
References: <426524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426524#pullrequestreview-3035598081
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You forgot two more instances of unused conditionals/code.

```diff
diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index e4e56249ae1f..388e4e53a407 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -524,36 +524,6 @@ let
           hash = "sha256-PuinMLhJ2W4KPXI5K0ujw85ENTB1wG7Hv785SZ55xnY=";
         })
       ]
-      ++ lib.optionals (!isElectron && !chromiumVersionAtLeast "137") [
-        # Backport "Add more CFI suppressions for inline PipeWire functions" from M137
-        # to fix SIGKILL (ud1) when screensharing with PipeWire 1.4+ and is_cfi = true.
-        # Our chromium builds set is_official_build = true, which in turn enables is_cfi.
-        # We don't apply this patch to electron, because we build electron with
-        # is_cfi = false and as such is not affected by this.
-        # https://chromium-review.googlesource.com/c/chromium/src/+/6421030
-        (fetchpatch {
-          name = "add-more-CFI-suppressions-for-inline-PipeWire-functions.patch";
-          url = "https://chromium.googlesource.com/chromium/src/+/0eebf40b9914bca8fe69bef8eea89522c1a5d4ce^!?format=TEXT";
-          decode = "base64 -d";
-          hash = "sha256-xMqGdu5Q8BGF/OIRdmMzPrrrMGDOSY2xElFfhRsJlDU=";
-        })
-      ]
-      ++ lib.optionals (!isElectron && !chromiumVersionAtLeast "136") [
-        # Backport "Only call format_message when needed" to fix print() crashing with is_cfi = true.
-        # We build electron is_cfi = false and as such electron is not affected by this.
-        # Started shipping with M136+.
-        # https://github.com/NixOS/nixpkgs/issues/401326
-        # https://gitlab.archlinux.org/archlinux/packaging/packages/chromium/-/issues/13
-        # https://skia-review.googlesource.com/c/skia/+/961356
-        (fetchpatch {
-          name = "only-call-format_message-when-needed.patch";
-          url = "https://skia.googlesource.com/skia/+/71685eda67178fa374d473ec1431fc459c83bb21^!?format=TEXT";
-          decode = "base64 -d";
-          stripLen = 1;
-          extraPrefix = "third_party/skia/";
-          hash = "sha256-aMqDjt/0cowqSm5DqcD3+zX+mtjydk396LD+B5F/3cs=";
-        })
-      ]
       ++ lib.optionals (chromiumVersionAtLeast "136") [
         # Modify the nodejs version check added in https://chromium-review.googlesource.com/c/chromium/src/+/6334038
         # to look for the minimal version, not the exact version (major.minor.patch). The linked CL makes a case for
```
