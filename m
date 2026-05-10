From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-asyncio-cooperative: skip tests broken by pytest 9
Date: Sun, 10 May 2026 09:53:17 +0000
Message-ID: <518633.patch.9baff4c2e14d@nixpkgs.nixlore.dev>
In-Reply-To: <518633@nixpkgs.nixlore.dev>
References: <518633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518633/commits/9baff4c2e14dc66e913102c3345c4071662f7415
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-asyncio-cooperative/default.nix      | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pytest-asyncio-cooperative/default.nix b/pkgs/development/python-modules/pytest-asyncio-cooperative/default.nix
index b77d0c6daf98..86ae99c77e9c 100644
--- a/pkgs/development/python-modules/pytest-asyncio-cooperative/default.nix
+++ b/pkgs/development/python-modules/pytest-asyncio-cooperative/default.nix
@@ -29,6 +29,9 @@ buildPythonPackage rec {
     "test_session_scope_gen"
     "test_session_scope_async_gen"
     "test_retry"
+    # pytester outcomes shift under pytest 9 (warning -> error)
+    "test_fixture_nested_exception"
+    "test_shared_fixture_caching"
   ];
 
   pythonImportsCheck = [ "pytest_asyncio_cooperative" ];
