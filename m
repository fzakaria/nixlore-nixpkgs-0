From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qbz: Add missing wrap enabling TLS support in the built-in browser
Date: Sun, 07 Jun 2026 01:15:25 +0000
Message-ID: <528992.patch.04ec7f254bf0@nixpkgs.nixlore.dev>
In-Reply-To: <528992@nixpkgs.nixlore.dev>
References: <528992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528992/commits/04ec7f254bf0da00f498c47f6e593bf888f7705a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The built-in browser does not work and shows "TLS support is not
available". Fix this by wrapping `glib-networking` and adding it to the
environment variable `GIO_EXTRA_MODULES`.

Fixes: #528935
Signed-off-by: Felix Singer <felixsinger@posteo.net>
(cherry picked from commit d2a5c9bf0b43190d96e163f1335f93389e48f913)
---
 pkgs/by-name/qb/qbz/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/qb/qbz/package.nix b/pkgs/by-name/qb/qbz/package.nix
index 24903c62a071..5bac63f9eeee 100644
--- a/pkgs/by-name/qb/qbz/package.nix
+++ b/pkgs/by-name/qb/qbz/package.nix
@@ -4,6 +4,7 @@
   clang,
   fetchFromGitHub,
   fetchNpmDeps,
+  glib-networking,
   lib,
   libappindicator,
   libappindicator-gtk3,
@@ -80,6 +81,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
           libayatana-appindicator
         ]
       }
+      --prefix GIO_EXTRA_MODULES : "${glib-networking}/lib/gio/modules"
     )
   '';
 
