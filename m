From: "Jonas de Faria Alves" <jonasfa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] android-cli: add platform x86_64-darwin
Date: Tue, 03 Nov 2026 00:14:42 +0000
Message-ID: <582484.patch.9203b2e69e69@nixpkgs.nixlore.dev>
In-Reply-To: <582484@nixpkgs.nixlore.dev>
References: <582484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582484/commits/9203b2e69e69764c255b82a1f970741dc0b3d075
X-GitHub-Login: jonasfa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: platform x86_64-darwin is not allowed in master
---
 pkgs/by-name/an/android-cli/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/an/android-cli/package.nix b/pkgs/by-name/an/android-cli/package.nix
index 82e69d3c255c..2b34e6f68bb6 100644
--- a/pkgs/by-name/an/android-cli/package.nix
+++ b/pkgs/by-name/an/android-cli/package.nix
@@ -15,6 +15,10 @@ let
       url = "https://dl.google.com/android/cli/${version}/linux_x86_64/android-cli";
       hash = "sha256-s07Quu7/oqruJyDYJJG5dYNWluLlaEBEkHi+yIVDZWQ=";
     };
+    x86_64-darwin = fetchurl {
+      url = "https://dl.google.com/android/cli/${version}/darwin_x86_64/android-cli";
+      hash = "sha256-TxAlYqjXrKMv/ln9kALQXsCWRnXt8X56w+THBUbzDdk=";
+    };
     aarch64-linux = fetchurl {
       url = "https://dl.google.com/android/cli/${version}/linux_arm64/android-cli";
       hash = "sha256-QvH7k3OjmM5ytl+h1z3ctrekGavfRc8KKTtRvqEojqU=";
@@ -87,6 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
     teams = with teams; [ android ];
     platforms = [
       "x86_64-linux"
+      "x86_64-darwin"
       "aarch64-linux"
       "aarch64-darwin"
     ];
