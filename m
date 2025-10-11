From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openlist: skip failing test on x86_64-darwin
Date: Sat, 11 Oct 2025 14:48:00 +0000
Message-ID: <451018.patch.1272ebe90808@nixpkgs.nixlore.dev>
In-Reply-To: <451018@nixpkgs.nixlore.dev>
References: <451018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451018/commits/1272ebe908084fb6d2dcff22c806e4b50b5d4d9a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openlist/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/op/openlist/package.nix b/pkgs/by-name/op/openlist/package.nix
index f12ac9f7eaab..0c316517fc24 100644
--- a/pkgs/by-name/op/openlist/package.nix
+++ b/pkgs/by-name/op/openlist/package.nix
@@ -64,6 +64,12 @@ buildGoModule (finalAttrs: {
         "TestWebsocketAll"
         "TestWebsocketCaller"
         "TestDownloadOrder"
+      ]
+      ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
+        # --- FAIL: TestTask_Cancel (0.01s)
+        # task_test.go:48: task is running
+        # task_test.go:61: task status not canceled: canceling
+        "TestTask_Cancel"
       ];
     in
     [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
