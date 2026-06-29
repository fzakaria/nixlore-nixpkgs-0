From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jax: disable test broken with numpy 2.5
Date: Mon, 29 Jun 2026 17:28:22 +0000
Message-ID: <536736.patch.ef9bf0291e09@nixpkgs.nixlore.dev>
In-Reply-To: <536736@nixpkgs.nixlore.dev>
References: <536736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536736/commits/ef9bf0291e0908cb3fc7217baaf8443f144e1e11
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jax/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
index b1e084faa030..cc3ae7a61914 100644
--- a/pkgs/development/python-modules/jax/default.nix
+++ b/pkgs/development/python-modules/jax/default.nix
@@ -132,6 +132,10 @@ buildPythonPackage (finalAttrs: {
     # --numprocesses.
     # New test in jax 0.10.2 (tests/random_impl_test.py).
     "test_random_bits"
+
+    # Jax uses deprecated numpy logic as an oracle. Fixed upstream in jax 0.11.0, can't be properly backported.
+    # https://github.com/jax-ml/jax/commit/d219f03b589a1075f499148113aa9c647e1be0b9
+    "testCross"
   ]
   ++ lib.optionals usingMKL [
     # See
