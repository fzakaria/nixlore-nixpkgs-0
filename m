From: "nikp123" <nikp123@e.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] platformio-chrootenv: Add libusb1 as a chroot dep
Date: Mon, 23 Feb 2026 15:32:00 +0000
Message-ID: <493365.patch.39a84e700208@nixpkgs.nixlore.dev>
In-Reply-To: <493365@nixpkgs.nixlore.dev>
References: <493365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493365/commits/39a84e7002087c96802809b5688b4f39103f3c91
X-GitHub-Login: nikp123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason why we need this as a chroot dependency is because some tools that
get installed via platformio will depend on libusb for proper functionality
(like minichlink).

As an example: minichlink is NOT packaged in nix and it requires libusb
to talk to the flashers for ch32 series of chips.
---
 pkgs/by-name/pl/platformio-chrootenv/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pl/platformio-chrootenv/package.nix b/pkgs/by-name/pl/platformio-chrootenv/package.nix
index 6e9b2710320c..1a0f6fe5644f 100644
--- a/pkgs/by-name/pl/platformio-chrootenv/package.nix
+++ b/pkgs/by-name/pl/platformio-chrootenv/package.nix
@@ -14,6 +14,7 @@ let
       platformio-core
       zlib
       git
+      libusb1
       xdg-user-dirs
       ncurses
       udev
