From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] nixos/vscodium: fix `machine` usage deprecation
Date: Mon, 20 Apr 2026 20:16:01 +0000
Message-ID: <511859.patch.ee5465f41a76@nixpkgs.nixlore.dev>
In-Reply-To: <511859@nixpkgs.nixlore.dev>
References: <511859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511859/commits/ee5465f41a766d02da158d4a05b1895535833e2c
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to define the variable `machine` here, that seems cleaner than
writing `${name}.method()` everywhere.

Test fails to evaluate because of the package.
---
 nixos/tests/vscodium.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/vscodium.nix b/nixos/tests/vscodium.nix
index 51c294d432e5..eee205e69607 100644
--- a/nixos/tests/vscodium.nix
+++ b/nixos/tests/vscodium.nix
@@ -51,6 +51,8 @@ let
         enableOCR = true;
 
         testScript = ''
+          machine = ${name}
+
           @polling_condition
           def codium_running():
               machine.succeed('pgrep -x codium')
