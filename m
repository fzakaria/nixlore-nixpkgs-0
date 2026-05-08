From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tor: 0.4.9.7 -> 0.4.9.8
Date: Fri, 08 May 2026 00:05:19 +0000
Message-ID: <517860.patch.393714b18177@nixpkgs.nixlore.dev>
In-Reply-To: <517860@nixpkgs.nixlore.dev>
References: <517860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517860/commits/393714b181776a2e5f923750f91cd8022430d422
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://gitlab.torproject.org/tpo/core/tor/-/raw/tor-0.4.9.8/ReleaseNotes

v0.4.9.7 had a CI/release engineering issue where the fallback directory
list was not populated, so all clients will directly request the
directory authorities to try to bootstrap. My understanding is that this
will generally not affect visible client behavior, but *will* place
undue load on the network itself.

(cherry picked from commit 7dcee78a4f6112f3e82d0af525dc53297b5517c9)
---
 pkgs/by-name/to/tor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/tor/package.nix b/pkgs/by-name/to/tor/package.nix
index 116cefd84c32..d9c20ea7469a 100644
--- a/pkgs/by-name/to/tor/package.nix
+++ b/pkgs/by-name/to/tor/package.nix
@@ -46,11 +46,11 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tor";
-  version = "0.4.9.7";
+  version = "0.4.9.8";
 
   src = fetchurl {
     url = "https://dist.torproject.org/tor-${finalAttrs.version}.tar.gz";
-    hash = "sha256-WnQPMvaIrInAZjRcOLR7ooawxDlNNRslH/SLalOUYY8=";
+    hash = "sha256-rB85Ti3Sqwh30n2Sj9DZ6GZi/jymr9/7n9m28PltBd4=";
   };
 
   outputs = [
