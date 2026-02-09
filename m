From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tectonic: set pname and version
Date: Mon, 09 Feb 2026 09:22:09 +0000
Message-ID: <488668.patch.6a1200c2aa56@nixpkgs.nixlore.dev>
In-Reply-To: <488668@nixpkgs.nixlore.dev>
References: <488668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488668/commits/6a1200c2aa56cafc1a78dc83e906d965405a6d2b
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tectonic/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/tectonic/package.nix b/pkgs/by-name/te/tectonic/package.nix
index 200c6f8b6368..0f36036bfcfb 100644
--- a/pkgs/by-name/te/tectonic/package.nix
+++ b/pkgs/by-name/te/tectonic/package.nix
@@ -9,7 +9,8 @@
 }:
 
 symlinkJoin {
-  name = "${tectonic-unwrapped.pname}-wrapped-${tectonic-unwrapped.version}";
+  inherit (tectonic-unwrapped) version;
+  pname = "${tectonic-unwrapped.pname}-wrapped";
   paths = [ tectonic-unwrapped ];
 
   nativeBuildInputs = [ makeBinaryWrapper ];
