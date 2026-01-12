From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/34] nixos/test-driver: Adjust `__call__` timeout parameter to match new name
Date: Mon, 12 Jan 2026 08:42:55 +0000
Message-ID: <479285.patch.aa14673b7a8e@nixpkgs.nixlore.dev>
In-Reply-To: <479285@nixpkgs.nixlore.dev>
References: <479285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479285/commits/aa14673b7a8e74ea381086796b74578d9528a22f
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-script-prepend.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/test-script-prepend.py b/nixos/lib/test-script-prepend.py
index 067fd20fe7c5..6be20270c6cc 100644
--- a/nixos/lib/test-script-prepend.py
+++ b/nixos/lib/test-script-prepend.py
@@ -13,7 +13,7 @@ from unittest import TestCase
 
 
 class RetryProtocol(Protocol):
-    def __call__(self, fn: Callable, timeout: int = 900) -> None:
+    def __call__(self, fn: Callable, timeout_seconds: int = 900) -> None:
         raise Exception("This is just type information for the Nix test driver")
 
 
