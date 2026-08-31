From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libidn2: enable strictDeps and structuredAttrs for non-bootstrap build
Date: Mon, 31 Aug 2026 10:09:27 +0000
Message-ID: <558336.patch.971823d346eb@nixpkgs.nixlore.dev>
In-Reply-To: <558336@nixpkgs.nixlore.dev>
References: <558336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558336/commits/971823d346eb687113499c96b7f1140a233c996d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libidn2/no-bootstrap-reference.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/libidn2/no-bootstrap-reference.nix b/pkgs/development/libraries/libidn2/no-bootstrap-reference.nix
index 773dfb6efe0f..8e918e04ff0c 100644
--- a/pkgs/development/libraries/libidn2/no-bootstrap-reference.nix
+++ b/pkgs/development/libraries/libidn2/no-bootstrap-reference.nix
@@ -18,6 +18,9 @@ runCommandLocal "${libidn2.pname}-${libidn2.version}"
       inherit (libidn2) out info devdoc; # no need to touch these store paths
     };
     inherit (libidn2) meta pname version;
+
+    strictDeps = true;
+    __structuredAttrs = true;
   }
   ''
     cp -r '${libidn2.bin}' "$bin"
