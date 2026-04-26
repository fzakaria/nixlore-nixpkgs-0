From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/testing: init meta.teams
Date: Sun, 26 Apr 2026 06:09:46 +0000
Message-ID: <513598.patch.a03c983270c0@nixpkgs.nixlore.dev>
In-Reply-To: <513598@nixpkgs.nixlore.dev>
References: <513598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513598/commits/a03c983270c05325379c31fb797225b1885982b7
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/redirects.json | 3 +++
 nixos/lib/testing/meta.nix      | 7 +++++++
 2 files changed, 10 insertions(+)

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 88cb8f37f146..59092e94d4f5 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -2249,6 +2249,9 @@
   "test-opt-meta.maintainers": [
     "index.html#test-opt-meta.maintainers"
   ],
+  "test-opt-meta.teams": [
+    "index.html#test-opt-meta.teams"
+  ],
   "test-opt-meta.platforms": [
     "index.html#test-opt-meta.platforms"
   ],
diff --git a/nixos/lib/testing/meta.nix b/nixos/lib/testing/meta.nix
index 1e8f37cf9b51..07569961daeb 100644
--- a/nixos/lib/testing/meta.nix
+++ b/nixos/lib/testing/meta.nix
@@ -22,6 +22,13 @@ in
                 The [list of maintainers](https://nixos.org/manual/nixpkgs/stable/#var-meta-maintainers) for this test.
               '';
             };
+            teams = mkOption {
+              type = types.listOf types.raw;
+              default = [ ];
+              description = ''
+                The [list of teams](https://nixos.org/manual/nixpkgs/stable/#var-meta-teams) for this test.
+              '';
+            };
             timeout = mkOption {
               type = types.nullOr types.int;
               default = 3600; # 1 hour
