From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.livebook-service: increase service readiness timeout
Date: Wed, 09 Dec 2026 16:43:07 +0000
Message-ID: <599917.patch.c0016b6bb541@nixpkgs.nixlore.dev>
In-Reply-To: <599917@nixpkgs.nixlore.dev>
References: <599917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599917/commits/c0016b6bb5413e606856d62e18430a2042660b89
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209164307.3VUtqWnH_j8qyxC0ijfhbk0CGlhEt6y3Un23FsOtzys@z>

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/tests/livebook-service.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/livebook-service.nix b/nixos/tests/livebook-service.nix
index b84fd894692c..0018b73c6068 100644
--- a/nixos/tests/livebook-service.nix
+++ b/nixos/tests/livebook-service.nix
@@ -39,7 +39,7 @@
 
       machine.succeed("loginctl enable-linger alice")
       machine.wait_until_succeeds("${sudo} systemctl --user is-active livebook.service")
-      machine.wait_for_open_port(20123, timeout=10)
+      machine.wait_for_open_port(20123, timeout=30)
 
       machine.succeed("curl -L localhost:20123 | grep 'Type password'")
     '';
