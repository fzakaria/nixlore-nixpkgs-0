From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.ly: fix aarch64-linux test
Date: Fri, 24 Oct 2025 10:27:13 +0000
Message-ID: <455191.patch.15bd3ae26278@nixpkgs.nixlore.dev>
In-Reply-To: <455191@nixpkgs.nixlore.dev>
References: <455191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455191/commits/15bd3ae26278a39eca5fd21e0cb8f447e4759936
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was failing with xserver crashing, full logs
https://github.com/NixOS/nixpkgs/pull/427541#issuecomment-3111046240

Co-Authored-By: Markus Wamser <wamserma@users.noreply.github.com>
Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/tests/ly.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/ly.nix b/nixos/tests/ly.nix
index 81a84d92da1e..a9c74c5f3ca7 100644
--- a/nixos/tests/ly.nix
+++ b/nixos/tests/ly.nix
@@ -67,6 +67,8 @@ in
           # reset cursor to user selection
           machine.send_key("tab")
 
+      # https://github.com/NixOS/nixpkgs/pull/455191#discussion_r2507716719
+      machine.wait_until_succeeds("getfacl /dev/dri/card0 | grep video")
       machine.wait_until_tty_matches("1", "password")
       machine.send_key("ctrl-alt-f1")
       machine.sleep(1)
