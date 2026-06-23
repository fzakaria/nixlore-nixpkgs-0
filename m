From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ifstate: patch ethtool path
Date: Tue, 23 Jun 2026 15:22:34 +0000
Message-ID: <534621.patch.7af92ba226b2@nixpkgs.nixlore.dev>
In-Reply-To: <534621@nixpkgs.nixlore.dev>
References: <534621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534621/commits/7af92ba226b2e5085ce6f8a30f225c9dc739882b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/if/ifstate/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/if/ifstate/package.nix b/pkgs/by-name/if/ifstate/package.nix
index 1a215e80e3fb..3af27b81f119 100644
--- a/pkgs/by-name/if/ifstate/package.nix
+++ b/pkgs/by-name/if/ifstate/package.nix
@@ -4,6 +4,7 @@
   yq,
   python3Packages,
   fetchFromCodeberg,
+  ethtool,
   iproute2,
   libbpf,
   nixosTests,
@@ -62,6 +63,9 @@ let
     postPatch = ''
       substituteInPlace libifstate/routing/__init__.py \
         --replace-fail '/usr/share/iproute2' '${iproute2}/share/iproute2'
+
+      substituteInPlace libifstate/link/base.py \
+        --replace-fail "/usr/sbin/ethtool" "${lib.getExe ethtool}"
     ''
     + lib.optionalString withBpf ''
       substituteInPlace libifstate/bpf/ctypes.py \
