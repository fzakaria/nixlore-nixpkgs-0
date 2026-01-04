From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] nixosTests.ec2-image: fix systemd start-limit-hit in decompression tests
Date: Sun, 04 Jan 2026 16:47:49 +0000
Message-ID: <476897.patch.a35e3e977794@nixpkgs.nixlore.dev>
In-Reply-To: <476897@nixpkgs.nixlore.dev>
References: <476897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476897/commits/a35e3e977794dc75e66356e1a3e418097522634c
X-GitHub-Login: jrddunbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The decompression subtests restart fetch-ec2-metadata multiple times
in quick succession, hitting systemd's rate limiter. Reset the failure
counter before each restart.
---
 nixos/tests/ec2-image.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/ec2-image.nix b/nixos/tests/ec2-image.nix
index 0e0d5fde4a17..b54b153bd52e 100644
--- a/nixos/tests/ec2-image.nix
+++ b/nixos/tests/ec2-image.nix
@@ -195,7 +195,7 @@ in
         test_marker = f"{format_name}-decompression-test"
         with open(user_data_path, "wb") as f:
             f.write(compressed_data)
-        machine.succeed("systemctl restart fetch-ec2-metadata")
+        machine.succeed("systemctl reset-failed fetch-ec2-metadata; systemctl restart fetch-ec2-metadata")
         result = machine.succeed("cat /etc/ec2-metadata/user-data")
         assert test_marker in result, f"Expected '{test_marker}' in decompressed {format_name} content, got: {result}"
         journal = machine.succeed("journalctl -u fetch-ec2-metadata --no-pager -b")
