From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xbase: mark `broken` for removal
Date: Tue, 15 Jul 2025 09:04:42 +0000
Message-ID: <425347.patch.e2fe34c798e4@nixpkgs.nixlore.dev>
In-Reply-To: <425347@nixpkgs.nixlore.dev>
References: <425347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425347/commits/e2fe34c798e4dd6bef8e7d8879647b74c9d3bd7a
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on `gcc-14` as https://hydra.nixos.org/build/300549105:

    xbstring.cpp: In member function 'xbString& xbString::sprintf(const char*, ...)':
    xbstring.cpp:297:3: error: 'va_start' was not declared in this scope
      297 |   va_start(ap, format);
          |   ^~~~~~~~
    xbstring.cpp:314:3: error: 'va_end' was not declared in this scope
      314 |   va_end(ap);
          |   ^~~~~~
---
 pkgs/by-name/xb/xbase/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xb/xbase/package.nix b/pkgs/by-name/xb/xbase/package.nix
index cd512138b5d3..a1334c95d125 100644
--- a/pkgs/by-name/xb/xbase/package.nix
+++ b/pkgs/by-name/xb/xbase/package.nix
@@ -34,6 +34,7 @@ stdenv.mkDerivation rec {
     homepage = "https://sourceforge.net/projects/xdb/";
     description = "C++ class library formerly known as XDB";
     platforms = platforms.linux;
+    broken = true; # Fails to build against gcc-14, no upstream activity.
     license = licenses.lgpl2;
   };
 }
