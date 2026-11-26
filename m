From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] speex: enable strictDeps
Date: Thu, 26 Nov 2026 17:22:45 +0000
Message-ID: <593729.patch.88966f9430cf@nixpkgs.nixlore.dev>
In-Reply-To: <593729@nixpkgs.nixlore.dev>
References: <593729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593729/commits/88966f9430cf0691b0e073a79122473a8284b825
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/speex/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/speex/default.nix b/pkgs/development/libraries/speex/default.nix
index b8f50a96e86b..e5333893c70b 100644
--- a/pkgs/development/libraries/speex/default.nix
+++ b/pkgs/development/libraries/speex/default.nix
@@ -37,6 +37,8 @@ stdenv.mkDerivation rec {
   # TODO: Remove this will help with immediate backward compatibility
   propagatedBuildInputs = [ speexdsp ];
 
+  strictDeps = true;
+
   configureFlags = lib.optionals withFft [
     "--with-fft=gpl-fftw3"
   ];
