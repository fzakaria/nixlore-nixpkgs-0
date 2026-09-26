From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.pocket-id: fix postgresql test
Date: Sat, 26 Sep 2026 17:46:26 +0000
Message-ID: <567211.patch.0790a027a9e6@nixpkgs.nixlore.dev>
In-Reply-To: <567211@nixpkgs.nixlore.dev>
References: <567211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567211/commits/0790a027a9e66eacdf9126e719692e2b5a36bb27
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi coding agent (gpt-5.6-sol)
---
 nixos/tests/pocket-id.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/pocket-id.nix b/nixos/tests/pocket-id.nix
index d79866882c17..5acbd9e5575d 100644
--- a/nixos/tests/pocket-id.nix
+++ b/nixos/tests/pocket-id.nix
@@ -36,13 +36,18 @@ in
           enable = true;
           settings = {
             PORT = 10001;
-            DB_CONNECTION_STRING = "host=/run/postgresql user=${username} database=${username}";
+            DB_CONNECTION_STRING = "postgresql:///${username}?host=/run/postgresql";
           };
           credentials = {
             inherit ENCRYPTION_KEY;
           };
         };
 
+        systemd.services.pocket-id = {
+          after = [ "postgresql.target" ];
+          requires = [ "postgresql.target" ];
+        };
+
         services.postgresql = {
           enable = true;
           ensureUsers = [
