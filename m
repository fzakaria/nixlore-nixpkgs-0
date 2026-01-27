From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: use Rust where possible
Date: Tue, 27 Jan 2026 09:39:56 +0000
Message-ID: <484324.patch.5fbf35aed721@nixpkgs.nixlore.dev>
In-Reply-To: <484324@nixpkgs.nixlore.dev>
References: <484324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484324/commits/5fbf35aed721519613aa59a1dc58869cfdc34719
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Future versions of Git are going to require Rust, and Rust was added as
a "test balloon" in v2.52.0 so downstream distributions -- such as
ourselves -- can start ironing out the problems.  Support for this was
added as an option in #476300 / 0869356f401a (git: add rust opt-in,
2025-12-31), but the default packaging wasn't changed at that time.

To get as much exposure for that as possible, default to enabling
compilation with Rust where possible.  There are two exceptions that
don't currently work:

- gitMinimal, which is currently required to build Rust, so cannot
  depend on it without creating a circular dependency.  Fixing that
  bootstrap issue is a future project.
- Platforms that don't have any support for Rust.  There's not much we
  can do about those!
---
 pkgs/by-name/gi/git/package.nix | 2 +-
 pkgs/top-level/all-packages.nix | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index a1bc5aca526c..bd020d29b5be 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -51,7 +51,7 @@
   deterministic-host-uname, # trick Makefile into targeting the host platform when cross-compiling
   doInstallCheck ? !stdenv.hostPlatform.isDarwin, # extremely slow on darwin
   tests,
-  rustSupport ? false,
+  rustSupport ? lib.meta.availableOn stdenv.hostPlatform rustc,
   cargo,
   rustc,
 }:
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index acec04ef9adc..8f128b65b54b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1147,6 +1147,7 @@ with pkgs;
     osxkeychainSupport = false;
     pythonSupport = false;
     perlSupport = false;
+    rustSupport = false; # Needed for bootstrap
     withpcre2 = false;
   };
 
