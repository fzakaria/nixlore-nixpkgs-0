From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.pydantic: fix CVE-2026-133422
Date: Sun, 06 Dec 2026 23:52:57 +0000
Message-ID: <598511.patch.756e7c008b4b@nixpkgs.nixlore.dev>
In-Reply-To: <598511@nixpkgs.nixlore.dev>
References: <598511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598511/commits/756e7c008b4b43a08e0e06344b45bbd9051fef77
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydantic/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/pydantic/default.nix b/pkgs/development/python-modules/pydantic/default.nix
index bb7671475e54..8332a20e77d8 100644
--- a/pkgs/development/python-modules/pydantic/default.nix
+++ b/pkgs/development/python-modules/pydantic/default.nix
@@ -62,6 +62,14 @@ buildPythonPackage rec {
       extraPrefix = "pydantic/v1/";
       hash = "sha256-dZyNQwbMZuQeQwVVHkvNQJU9+Jw4TSPtrsTA3ICKyxA=";
     })
+    (fetchpatch {
+      pname = "CVE-2026-133422";
+      name = "CVE-2026-133422.patch";
+      url = "https://github.com/pydantic/pydantic/commit/6470d0d38b1b8b300ce278dca28e3a8645959530.patch";
+      relative = "pydantic";
+      extraPrefix = "pydantic/v1/";
+      hash = "sha256-Ep3ka8HqnBDEaBVlbZzHjxmDeQs0op6SMBsWLgJRavM=";
+    })
   ]
   # Keep bundled core tests consistent with the patched dependency.
   ++ pydantic-core.patches;
