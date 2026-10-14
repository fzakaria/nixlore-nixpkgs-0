From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 74/82] needle: use native build system
Date: Wed, 14 Oct 2026 12:58:20 +0000
Message-ID: <574002.patch.81d1cc6e1c96@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/81d1cc6e1c9659c3f93cf332151c5a9e3f86d8ce
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’s deprecated, but the Swift Build build system is not working.
---
 pkgs/by-name/ne/needle/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ne/needle/package.nix b/pkgs/by-name/ne/needle/package.nix
index c7a8021f6e94..b8297255e4b6 100644
--- a/pkgs/by-name/ne/needle/package.nix
+++ b/pkgs/by-name/ne/needle/package.nix
@@ -30,6 +30,9 @@ stdenv.mkDerivation rec {
 
   propagatedBuildInputs = [ sqlite ];
 
+  # Using Swift Build doesn’t work. It fails to build Swift Syntax when it references its SPIs.
+  swiftpmFlags = [ "--build-system=native" ];
+
   configurePhase = generated.configure;
 
   installPhase = ''
