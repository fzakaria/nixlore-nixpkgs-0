From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] setup-hooks/multiple-outputs: remove pkg-config file patching
Date: Tue, 06 Jan 2026 15:20:55 +0000
Message-ID: <477467.patch.bd34870f442e@nixpkgs.nixlore.dev>
In-Reply-To: <477467@nixpkgs.nixlore.dev>
References: <477467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477467/commits/bd34870f442e41b32997186da61d3b882976280b
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was added with initial implemention of multiple outputs:
<https://github.com/NixOS/nixpkgs/pull/7701>.

Problems with the generated pkg-config modules should be addressed at
the package level through correct configuration. The current approach
hides problems that resurface later (e.g., incorrectly generated cmake
config files in <https://github.com/NixOS/nixpkgs/pull/477258>) and is
sometimes not enough requiring further patching (e.g., see the removed
`postFixup` in <https://github.com/NixOS/nixpkgs/pull/477412>).

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/build-support/setup-hooks/multiple-outputs.sh | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
index cc3ab4816fa2..57456a09a5d9 100644
--- a/pkgs/build-support/setup-hooks/multiple-outputs.sh
+++ b/pkgs/build-support/setup-hooks/multiple-outputs.sh
@@ -172,11 +172,6 @@ _multioutDevs() {
     moveToOutput lib/cmake "${!outputDev}"
     moveToOutput share/aclocal "${!outputDev}"
     # don't move *.la, as libtool needs them in the directory of the library
-
-    for f in "${!outputDev}"/{lib,share}/pkgconfig/*.pc; do
-        echo "Patching '$f' includedir to output ${!outputInclude}"
-        sed -i "/^includedir=/s,=\${prefix},=${!outputInclude}," "$f"
-    done
 }
 
 # Make the "dev" propagate other outputs needed for development.
