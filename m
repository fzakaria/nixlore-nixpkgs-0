From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ironbar: fix build with system libgit2
Date: Tue, 10 Nov 2026 06:41:09 +0000
Message-ID: <585944.patch.b377d9ad5f1c@nixpkgs.nixlore.dev>
In-Reply-To: <585944@nixpkgs.nixlore.dev>
References: <585944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585944/commits/b377d9ad5f1c23c419c4ab18203f6d55fcf9522e
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/ironbar/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ir/ironbar/package.nix b/pkgs/by-name/ir/ironbar/package.nix
index f8ce5c82b462..e1084f89febd 100644
--- a/pkgs/by-name/ir/ironbar/package.nix
+++ b/pkgs/by-name/ir/ironbar/package.nix
@@ -22,6 +22,7 @@
   libpulseaudio,
   libinput,
   libevdev,
+  libgit2,
   features ? [ ],
   systemdLibs,
   dbus,
@@ -56,6 +57,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libxkbcommon
     systemdLibs
     dbus
+    libgit2
   ]
   ++ lib.optionals (hasFeature "volume") [ libpulseaudio ]
   ++ lib.optionals (hasFeature "cairo") [ luajit ]
