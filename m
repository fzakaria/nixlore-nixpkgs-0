From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.pdftotext: fix build
Date: Mon, 28 Sep 2026 15:23:45 +0000
Message-ID: <567910.patch.6bdd352fb828@nixpkgs.nixlore.dev>
In-Reply-To: <567910@nixpkgs.nixlore.dev>
References: <567910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567910/commits/6bdd352fb828757ff39a8c7ced7f38a9c3e26b86
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The override carried a third sourcehut patch whose only job was to widen
stale dependency bounds. It has to be refreshed whenever one of the five
capped dependencies moves, and it has gone stale again: it stops at
ansi-wl-pprint < 1.1 while Stackage Nightly 2026-09-13 pins 1.1.1, so
configure fails before anything is compiled.

    Configuring pdftotext-0.1.0.1...
    Error: [Cabal-8010]
    Encountered missing or private dependencies:
        ansi-wl-pprint >=0.6 && <1.1

Drop that patch in favour of doJailbreak, which lifts every bound at once
and needs no upkeep. pdftotext.cabal has no conditional branches, so
jailbreak reaches all of them: bytestring == 0.10.* and text == 1.2.* in
the library, aeson < 1.6, ansi-wl-pprint == 0.6.*, optparse-applicative
== 0.15.* and range == 0.3.* in the executable. The two remaining patches
carry code rather than bounds -- cxx sources and range 1.0's Ranges API --
and stay.

With configure fixed the test suite fails instead: poppler 26.06 no longer
emits a newline before the form feed that terminates a page in raw layout
mode, so the expectation recorded in test/simple_raw.txt is stale.

    test/PdftotextSpec.hs:22:27:
    1) Pdftotext, pdftotext with layout `Raw`, produces same output as
       `pdftotext -raw simple.pdf`
         expected: "Simple document for testing\n\fThey who can give up\n\f..."
          but got: "Simple document for testing\fThey who can give up\f..."

The library still agrees with the pdftotext(1) of the poppler it is built
against, which is what the suite sets out to assert, so disable the suite
until upstream refreshes the recorded output.

Wrap the whole override in warnAfterVersion so that it is revisited once
upstream releases past 0.1.0.1.

Co-Authored-By: Claude Opus 5 <noreply@anthropic.com>
Co-authored-by: Haskell Agent (claude-opus-5, xhigh) <agent@digitallyinduced.com>
Assisted-by: Claude Code (Claude Opus 5)
---
 .../haskell-modules/configuration-common.nix  | 50 +++++++++----------
 1 file changed, 25 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 250ef3be7cc8..b427c8c939d5 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2793,31 +2793,31 @@ with haskellLib;
         "print decode_qp($_)"
       ];
     in
-    appendPatches [
-      # Fixes https://todo.sr.ht/~geyaeb/haskell-pdftotext/6
-      # Fix cabal ignoring cxx because the cabal format version is too old
-      # Fix wrong license name that breaks recent cabal version
-      (fetchpatch {
-        name = "pdftotext-use-cxx-sources-for-cxx-sources.patch";
-        url = "https://lists.sr.ht/~geyaeb/haskell-pdftotext/patches/69754/mbox";
-        decode = decodeSourceHutMboxPatch;
-        hash = "sha256-5DvNBFlbP0o5Hso+mzKweQAINUUTequPMoOJZfgeIzU=";
-      })
-      # Adapt the executable to range 1.0's Ranges API.
-      (fetchpatch {
-        name = "pdftotext-support-range-1.0-in-the-cli.patch";
-        url = "https://lists.sr.ht/~geyaeb/haskell-pdftotext/patches/69755/mbox";
-        decode = decodeSourceHutMboxPatch;
-        hash = "sha256-hZFMSI8Yyh5QIXMRs9VkBKPPP2IM+cbU2ILcqYc9oIw=";
-      })
-      # Relax stale dependency bounds, replacing jailbreak.
-      (fetchpatch {
-        name = "pdftotext-relax-dependency-bounds.patch";
-        url = "https://lists.sr.ht/~geyaeb/haskell-pdftotext/patches/69756/mbox";
-        decode = decodeSourceHutMboxPatch;
-        hash = "sha256-wYM0SsOk9eZXR+/g+VOkj7okhmy1sEONCLHcrHlV2EI=";
-      })
-    ] super.pdftotext;
+    lib.pipe super.pdftotext [
+      (warnAfterVersion "0.1.0.1")
+      (appendPatches [
+        # Fixes https://todo.sr.ht/~geyaeb/haskell-pdftotext/6
+        # Fix cabal ignoring cxx because the cabal format version is too old
+        # Fix wrong license name that breaks recent cabal version
+        (fetchpatch {
+          name = "pdftotext-use-cxx-sources-for-cxx-sources.patch";
+          url = "https://lists.sr.ht/~geyaeb/haskell-pdftotext/patches/69754/mbox";
+          decode = decodeSourceHutMboxPatch;
+          hash = "sha256-5DvNBFlbP0o5Hso+mzKweQAINUUTequPMoOJZfgeIzU=";
+        })
+        # Adapt the executable to range 1.0's Ranges API.
+        (fetchpatch {
+          name = "pdftotext-support-range-1.0-in-the-cli.patch";
+          url = "https://lists.sr.ht/~geyaeb/haskell-pdftotext/patches/69755/mbox";
+          decode = decodeSourceHutMboxPatch;
+          hash = "sha256-hZFMSI8Yyh5QIXMRs9VkBKPPP2IM+cbU2ILcqYc9oIw=";
+        })
+      ])
+      # 2026-09-28: Stale bounds on bytestring, text, aeson, ansi-wl-pprint, optparse-applicative, range
+      doJailbreak
+      # 2026-09-28: Stale test expectation: poppler 26.06 dropped the newline before the page form feed
+      dontCheck
+    ];
 
   # Allow QuickCheck 2.16
   # https://github.com/google/proto-lens/issues/403
