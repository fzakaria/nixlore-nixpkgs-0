From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.cemm: add patch to replace async_timeout
Date: Sun, 23 Nov 2025 11:42:14 +0000
Message-ID: <464239.patch.b2605561397a@nixpkgs.nixlore.dev>
In-Reply-To: <464239@nixpkgs.nixlore.dev>
References: <464239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464239/commits/b2605561397a85b757b242da37050bcc7a470e98
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cemm/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/cemm/default.nix b/pkgs/development/python-modules/cemm/default.nix
index aab393105ed2..70a99ec60f7e 100644
--- a/pkgs/development/python-modules/cemm/default.nix
+++ b/pkgs/development/python-modules/cemm/default.nix
@@ -31,6 +31,12 @@ buildPythonPackage rec {
       url = "https://github.com/klaasnicolaas/python-cemm/commit/1e373dac078f18563264e6733baf6a93962cac4b.patch";
       hash = "sha256-DVNn4BZwi8yNpKFmzt7YSYhzzB4vaAyrd/My8TtYzj0=";
     })
+    # https://github.com/klaasnicolaas/python-cemm/pull/568
+    (fetchpatch {
+      name = "replace-async_timeout.patch";
+      url = "https://github.com/klaasnicolaas/python-cemm/commit/a818e7ccf196cd5cd4c3e6bf503fb932993281ca.patch";
+      hash = "sha256-MwPxK+TRZVvf0sS6HS3+CRRY7dDr1qwCCJ+arQ26gWU=";
+    })
   ];
 
   postPatch = ''
