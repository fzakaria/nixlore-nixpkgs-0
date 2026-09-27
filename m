From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] roleHook: init
Date: Sun, 27 Sep 2026 13:11:11 +0000
Message-ID: <567488.patch.18c6e3e3c5e5@nixpkgs.nixlore.dev>
In-Reply-To: <567488@nixpkgs.nixlore.dev>
References: <567488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567488/commits/18c6e3e3c5e58207d68c83d44a6621aaca805a41
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow using the hook in by-name packages
---
 pkgs/top-level/all-packages.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b376c5e50c4a..47d68225d826 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -899,6 +899,11 @@ with pkgs;
     makeWrapper = makeBinaryWrapper;
   };
 
+  roleHook = makeSetupHook {
+    name = "role-hook";
+    meta.license = lib.licenses.mit;
+  } ../build-support/setup-hooks/role.bash;
+
   separateDebugInfo = makeSetupHook {
     name = "separate-debug-info-hook";
     meta.license = lib.licenses.mit;
