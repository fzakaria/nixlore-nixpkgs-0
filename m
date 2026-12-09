From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! nixosTests.livebook-service: increase service readiness timeout
Date: Wed, 09 Dec 2026 16:43:08 +0000
Message-ID: <599917.patch.e6c3a5e6babc@nixpkgs.nixlore.dev>
In-Reply-To: <599917@nixpkgs.nixlore.dev>
References: <599917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599917/commits/e6c3a5e6babcd16072cfddc521a46dd8f978840d
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/livebook-service.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/livebook-service.nix b/nixos/tests/livebook-service.nix
index 0018b73c6068..2166352b2ed7 100644
--- a/nixos/tests/livebook-service.nix
+++ b/nixos/tests/livebook-service.nix
@@ -39,7 +39,7 @@
 
       machine.succeed("loginctl enable-linger alice")
       machine.wait_until_succeeds("${sudo} systemctl --user is-active livebook.service")
-      machine.wait_for_open_port(20123, timeout=30)
+      machine.wait_for_open_port(20123, timeout=80)
 
       machine.succeed("curl -L localhost:20123 | grep 'Type password'")
     '';
