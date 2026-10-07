From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tor: fix tests in darwin sandbox
Date: Wed, 07 Oct 2026 17:40:09 +0000
Message-ID: <571442.patch.d2d718e48e4e@nixpkgs.nixlore.dev>
In-Reply-To: <571442@nixpkgs.nixlore.dev>
References: <571442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571442/commits/d2d718e48e4e311b6f03ffb75891cfb98003f691
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one of the tests requires local networking, which fails with `sandbox =
relaxed` on darwin. use the opt-out flag to allow this test to pass
successfully.

(cherry picked from commit f70bc6442dacdfc4fd3b7b20b24bc6ab6aebbb5c)
---
 pkgs/by-name/to/tor/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/to/tor/package.nix b/pkgs/by-name/to/tor/package.nix
index 84218086ec88..fc24935612ac 100644
--- a/pkgs/by-name/to/tor/package.nix
+++ b/pkgs/by-name/to/tor/package.nix
@@ -103,6 +103,9 @@ stdenv.mkDerivation (finalAttrs: {
   # https://gitlab.torproject.org/tpo/core/tor/-/issues/40912
   doCheck = !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch32);
 
+  # some tests (e.g. util/socketpair_ersatz) fail in the darwin sandbox otherwise.
+  __darwinAllowLocalNetworking = true;
+
   postInstall = ''
     mkdir -p $geoip/share/tor
     mv $out/share/tor/geoip{,6} $geoip/share/tor
