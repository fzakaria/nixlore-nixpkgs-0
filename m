From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/27] nixosTests.nspawn-interactive: fix ty check failure
Date: Mon, 26 Oct 2026 22:02:21 +0000
Message-ID: <579405.patch.15a7f80ac0ea@nixpkgs.nixlore.dev>
In-Reply-To: <579405@nixpkgs.nixlore.dev>
References: <579405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579405/commits/15a7f80ac0eab49517cdb1a77ab591249681e68c
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New ty complains:

Annotating the return type as `-> Iterator[Foo]` with `@contextmanager`
is deprecated. Use `-> Generator[Foo]` instead.
---
 nixos/tests/nixos-test-driver/nspawn-interactive.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/nixos-test-driver/nspawn-interactive.nix b/nixos/tests/nixos-test-driver/nspawn-interactive.nix
index 0fa23b36ec64..2d412e8ee18b 100644
--- a/nixos/tests/nixos-test-driver/nspawn-interactive.nix
+++ b/nixos/tests/nixos-test-driver/nspawn-interactive.nix
@@ -26,7 +26,7 @@ in
     import datetime as dt
     import os
     import subprocess
-    from collections.abc import Iterator
+    from collections.abc import Generator
     from contextlib import contextmanager
 
     from test_driver.driver import Driver, load_driver_configuration
@@ -75,7 +75,7 @@ in
         xdotool("key", "Return")
 
     @contextmanager
-    def test_display() -> Iterator[None]:
+    def test_display() -> Generator[None]:
         # Keep the viewer visible while debugging the outer test interactively.
         if driver.interactive and os.environ.get("DISPLAY"):
             yield
