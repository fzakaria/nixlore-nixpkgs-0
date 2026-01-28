From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] espeak-ng: enable compat symlinks like before
Date: Wed, 28 Jan 2026 20:53:57 +0000
Message-ID: <484856.patch.01dc71f9f730@nixpkgs.nixlore.dev>
In-Reply-To: <484856@nixpkgs.nixlore.dev>
References: <484856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484856/commits/01dc71f9f7308272e3b743c470d00ed5757cd083
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fetch upstream patch so that e.g. 'espeak' (no *-ng) exists like before.

(cherry picked from commit c9f96b2fce8c18255a01e100dddf9d5e35d33981)
---
 pkgs/by-name/es/espeak-ng/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/es/espeak-ng/package.nix b/pkgs/by-name/es/espeak-ng/package.nix
index 0afba656b601..2dcc47110610 100644
--- a/pkgs/by-name/es/espeak-ng/package.nix
+++ b/pkgs/by-name/es/espeak-ng/package.nix
@@ -74,6 +74,12 @@ stdenv.mkDerivation rec {
       url = "https://github.com/espeak-ng/espeak-ng/commit/83e646e711af608fafa8c01dd812cd29e073f644.patch";
       hash = "sha256-UHuURyqRy/JVYYJH5EI5J2cpBfCNeTE24sMmheb+D2Q=";
     })
+    # Remove after next release.
+    (fetchpatch {
+      name = "cmake-default-ESPEAK_COMPAT-to-ON.patch";
+      url = "https://github.com/espeak-ng/espeak-ng/commit/3dcbe7ea3ea85a9212968d0f05172dde4259e770.patch";
+      hash = "sha256-U694hGe+cwy7qLe/6XmNHYIhccJGsbM0CzPZT5pIpUI=";
+    })
   ]
   ++ lib.optionals mbrolaSupport [
     # Hardcode correct mbrola paths.
