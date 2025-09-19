From: =?utf-8?q?L=C3=A9ana_=E6=B1=9F?= <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wpa_supplicant: patch ext_password_file bug
Date: Fri, 19 Sep 2025 11:15:18 +0000
Message-ID: <444311.patch.812d5617e714@nixpkgs.nixlore.dev>
In-Reply-To: <444311@nixpkgs.nixlore.dev>
References: <444311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444311/commits/812d5617e71484219ee59f301b82fae4cca72a60
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit message from patch:
> When searching for a matching key in the external password file, strings
> were only compared up to the length of the key in the file. This meant
> searching for key "foo" could retrieve the incorrect password if keys
> "f" or "fo" were defined earlier in the file.

(cherry picked from commit 536130f788a060a2f1984d65e9c0c19717b786c4)
---
 pkgs/os-specific/linux/wpa_supplicant/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/linux/wpa_supplicant/default.nix b/pkgs/os-specific/linux/wpa_supplicant/default.nix
index 32481a4c757e..3819f40b85ff 100644
--- a/pkgs/os-specific/linux/wpa_supplicant/default.nix
+++ b/pkgs/os-specific/linux/wpa_supplicant/default.nix
@@ -39,6 +39,11 @@ stdenv.mkDerivation rec {
       url = "https://w1.fi/cgit/hostap/patch/?id=c330b5820eefa8e703dbce7278c2a62d9c69166a";
       hash = "sha256-5ti5OzgnZUFznjU8YH8Cfktrj4YBzsbbrEbNvec+ppQ=";
     })
+    (fetchpatch {
+      name = "ensure-full-key-match";
+      url = "https://git.w1.fi/cgit/hostap/patch/?id=1ce37105da371c8b9cf3f349f78f5aac77d40836";
+      hash = "sha256-leCk0oexNBZyVK5Q5gR4ZcgWxa0/xt/aU+DssTa0UwE=";
+    })
   ];
 
   # TODO: Patch epoll so that the dbus actually responds
