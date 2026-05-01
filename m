From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .gitattributes: update lock file attributes
Date: Fri, 01 May 2026 11:08:51 +0000
Message-ID: <515379.patch.5a18a22ae09c@nixpkgs.nixlore.dev>
In-Reply-To: <515379@nixpkgs.nixlore.dev>
References: <515379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515379/commits/5a18a22ae09c94a7720917169d65822ff4f08860
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mark additional lock files as generated (Rust, Ruby, PHP, and others).
Remove node-packages.nix as it isn't used in Nix anymore.
---
 .gitattributes | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/.gitattributes b/.gitattributes
index 6f006049e92d..d67974e66b69 100644
--- a/.gitattributes
+++ b/.gitattributes
@@ -1,7 +1,26 @@
-**/deps.nix linguist-generated
+# node/js lock files
+**/package-lock.json linguist-generated
+**/yarn.nix linguist-generated
+**/yarn.lock linguist-generated
+
+# Rust lock files
+**/Cargo.lock linguist-generated
+pkgs/build-support/rust/**/Cargo.lock -linguist-generated
+
+# NuGet, Gradle and others
 **/deps.json linguist-generated
+
+# Ruby lock files
+**/gemset.nix linguist-generated
+**/Gemfile.lock linguist-generated
+
+# PHP lock files
+**/composer.lock linguist-generated
+
+# various package managers and tools
+**/deps.nix linguist-generated
 **/deps.toml linguist-generated
-**/node-packages.nix linguist-generated
+
 
 pkgs/applications/editors/emacs-modes/*-generated.nix linguist-generated
 pkgs/development/r-modules/*-packages.nix linguist-generated
