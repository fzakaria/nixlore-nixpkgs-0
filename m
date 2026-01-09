From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/test-driver: Adjust `__call__` timeout parameter to match new name
Date: Fri, 09 Jan 2026 23:48:50 +0000
Message-ID: <478571.patch.aa14673b7a8e@nixpkgs.nixlore.dev>
In-Reply-To: <478571@nixpkgs.nixlore.dev>
References: <478571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478571/commits/aa14673b7a8e74ea381086796b74578d9528a22f
X-GitHub-Login: jpds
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
 
 
