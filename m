From: "Patrick Poitras" <patrick.f.poitras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add patch that suppresses ctrl-event-signal-change messages for wpa_supplicant
Date: Wed, 23 Jul 2025 14:47:04 +0000
Message-ID: <427767.patch.be05cf6a2ac1@nixpkgs.nixlore.dev>
In-Reply-To: <427767@nixpkgs.nixlore.dev>
References: <427767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427767/commits/be05cf6a2ac170027c34bb9278af7716d75e1ed7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5c14fd3cb4d5e0744c6471c9733e380dd935270a)
---
 pkgs/os-specific/linux/wpa_supplicant/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/linux/wpa_supplicant/default.nix b/pkgs/os-specific/linux/wpa_supplicant/default.nix
index 75c17d40a0e0..d51c0bb87aed 100644
--- a/pkgs/os-specific/linux/wpa_supplicant/default.nix
+++ b/pkgs/os-specific/linux/wpa_supplicant/default.nix
@@ -34,6 +34,11 @@ stdenv.mkDerivation rec {
       revert = true;
     })
     ./unsurprising-ext-password.patch
+    (fetchpatch {
+      name = "suppress-ctrl-event-signal-change.patch";
+      url = "https://w1.fi/cgit/hostap/patch/?id=c330b5820eefa8e703dbce7278c2a62d9c69166a";
+      hash = "sha256-5ti5OzgnZUFznjU8YH8Cfktrj4YBzsbbrEbNvec+ppQ=";
+    })
   ];
 
   # TODO: Patch epoll so that the dbus actually responds
