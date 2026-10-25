From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libspecbleach: don't opt in to bot updates, track noise-repellent
Date: Sun, 25 Oct 2026 20:25:21 +0000
Message-ID: <578969.patch.65e9e4693f78@nixpkgs.nixlore.dev>
In-Reply-To: <578969@nixpkgs.nixlore.dev>
References: <578969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578969/commits/65e9e4693f781b8b98bb31bcc6c5c5ea1399bfa2
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

noise-repellent hardcodes the libspecbleach tag it is built against
(GIT_TAG in its CMakeLists.txt), so libspecbleach must only be bumped
together with it. Opt out of r-ryantm updates; noise-repellent's
updateScript now bumps both.
---
 pkgs/by-name/li/libspecbleach/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libspecbleach/package.nix b/pkgs/by-name/li/libspecbleach/package.nix
index 3c4002c2c115..207e33d16443 100644
--- a/pkgs/by-name/li/libspecbleach/package.nix
+++ b/pkgs/by-name/li/libspecbleach/package.nix
@@ -8,6 +8,9 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libspecbleach";
+  # Must track the version pinned by noise-repellent's CMakeLists.txt.
+  # Updated together with noise-repellent via its update.sh.
+  # nixpkgs-update: no auto update
   version = "0.4.1";
 
   strictDeps = true;
