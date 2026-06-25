From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] buildMozillaMach: fix 152+ build with apple-sdk_26==26.0
Date: Thu, 25 Jun 2026 11:08:05 +0000
Message-ID: <535248.patch.03cf7038dbe1@nixpkgs.nixlore.dev>
In-Reply-To: <535248@nixpkgs.nixlore.dev>
References: <535248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535248/commits/03cf7038dbe17889b3348f9f2be4f11fa77f43e1
X-GitHub-Login: eeedean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firefox 152 added security-key WebAuthn PRF support using
AuthenticationServices declarations first available in SDK 26.4 [1].
But release-25.11 still carries 26.0. This breaks the build.

A "proper" fx would be to backport the new SDK to this branch (in
addition to the current 26.0 - to avoid rebuilds and regressions). But
since the branch is 2 weeks from EOL, and since the firefox patch that
requires the new version only fixes a Yubikey PRF authN flow that never
worked before Firefox 152, this patch only reverts the triggering patch.

[1] https://bugzilla.mozilla.org/show_bug.cgi?id=2036607

Assisted-by: OpenAI Codex <codex@openai.com>
---
 pkgs/build-support/build-mozilla-mach/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
index 060b064f59ec..c7b7c84c2560 100644
--- a/pkgs/build-support/build-mozilla-mach/default.nix
+++ b/pkgs/build-support/build-mozilla-mach/default.nix
@@ -327,6 +327,17 @@ buildStdenv.mkDerivation {
       # https://hg-edge.mozilla.org/mozilla-central/rev/aa8a29bd1fb9
       ./139-wayland-drag-animation.patch
     ]
+    # Revert WebAuthn PRF support for security keys, which uses
+    # AuthenticationServices declarations first available in SDK 26.4.
+    ++
+      lib.optionals (lib.versionAtLeast version "152" && lib.versionOlder apple-sdk_26.version "26.4")
+        [
+          (fetchpatch {
+            url = "https://github.com/mozilla-firefox/firefox/commit/f93c08b69a84009d794c20ce648605b70beef389.patch";
+            hash = "sha256-/m/y+m/eOe17XRqCIfsFHz3Sp1GT0e/xeKgfBCwlcQo=";
+            revert = true;
+          })
+        ]
     # Revert apple sdk bump to 26.1, 26.2 and 26.4
     ++
       lib.optionals (lib.versionAtLeast version "151" && lib.versionOlder apple-sdk_26.version "26.4")
