From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] nixos/k3s: run etcd test with correct k3s package
Date: Tue, 30 Sep 2025 21:31:29 +0000
Message-ID: <447586.patch.a7bc9869c20d@nixpkgs.nixlore.dev>
In-Reply-To: <447586@nixpkgs.nixlore.dev>
References: <447586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447586/commits/a7bc9869c20d85869db96041bdd45c4f5c74e7d0
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/k3s/etcd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/k3s/etcd.nix b/nixos/tests/k3s/etcd.nix
index c858dd4e0283..a44de1f6233f 100644
--- a/nixos/tests/k3s/etcd.nix
+++ b/nixos/tests/k3s/etcd.nix
@@ -50,6 +50,7 @@ import ../make-test-python.nix (
           services.k3s = {
             enable = true;
             role = "server";
+            package = k3s;
             extraFlags = [
               "--datastore-endpoint=\"http://192.168.1.1:2379\""
               "--disable coredns"
