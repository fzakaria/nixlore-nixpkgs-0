From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/selfoss: init
Date: Wed, 02 Sep 2026 18:50:12 +0000
Message-ID: <559239.patch.2b11bfedc6b4@nixpkgs.nixlore.dev>
In-Reply-To: <559239@nixpkgs.nixlore.dev>
References: <559239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559239/commits/2b11bfedc6b48ec4184a34c6a7dc19b6409e21c1
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix           |  1 +
 nixos/tests/selfoss.nix             | 92 +++++++++++++++++++++++++++++
 pkgs/by-name/se/selfoss/package.nix |  3 +
 3 files changed, 96 insertions(+)
 create mode 100644 nixos/tests/selfoss.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 4839cb6ec95c..c23ed7aebfba 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1606,6 +1606,7 @@ in
   searx = runTest ./searx.nix;
   seatd = runTest ./seatd.nix;
   seerr = runTest ./seerr.nix;
+  selfoss = runTest ./selfoss.nix;
   send = runTest ./send.nix;
   service-runner = runTest ./service-runner.nix;
   servo = runTest ./servo.nix;
diff --git a/nixos/tests/selfoss.nix b/nixos/tests/selfoss.nix
new file mode 100644
index 000000000000..0a9b38c5d1f0
--- /dev/null
+++ b/nixos/tests/selfoss.nix
@@ -0,0 +1,92 @@
+{ pkgs, ... }:
+
+let
+  articleTitle = "Hello from the test feed";
+in
+{
+  name = "selfoss";
+
+  meta.maintainers = with pkgs.lib.maintainers; [ h7x4 ];
+
+  containers.machine = {
+    networking.hosts."127.0.0.1" = [
+      "selfoss.local"
+      "feed.local"
+    ];
+
+    services.selfoss = {
+      enable = true;
+      nginx = {
+        enable = true;
+        virtualHost = "selfoss.local";
+      };
+      settings = {
+        username = "testuser";
+        # bcrypt hash of "testpass", computed with:
+        #   php -r 'echo password_hash("testpass", PASSWORD_BCRYPT);'
+        password = "$2y$12$s/LJYwyDbWJWIyQuUEhyHekD9V3mTLZsdwpuWxtTOgO2BtHGu5vyi";
+      };
+    };
+
+    services.nginx.virtualHosts."feed.local" =
+      let
+        url = "http://feed.local/";
+      in
+      {
+        root = pkgs.writeTextDir "rss.xml" ''
+          <?xml version="1.0" encoding="UTF-8"?>
+          <rss version="2.0">
+            <channel>
+              <title>Dummy feed</title>
+              <link>${url}</link>
+              <description>Dummy feed for testing</description>
+              <item>
+                <title>${articleTitle}</title>
+                <link>${url}article.html</link>
+                <guid>${url}article.html</guid>
+                <description>The lazy fox jumps over the quick brown dog</description>
+              </item>
+            </channel>
+          </rss>
+        '';
+      };
+  };
+
+  testScript = ''
+    import json
+    from typing import Any
+
+    start_all()
+
+    machine.wait_for_unit("phpfpm-selfoss_pool.service")
+    machine.wait_for_unit("nginx.service")
+    machine.wait_for_open_port(80)
+
+    # Otherwise the hourly timer can race with the manual update triggered below.
+    machine.succeed("systemctl stop --now selfoss-update.timer")
+
+    def api(path: str, curl_args: str = "") -> Any:
+        return json.loads(
+            machine.succeed(
+                f"curl --silent --fail --cookie-jar /tmp/cookies.txt --cookie /tmp/cookies.txt"
+                f" {curl_args} http://selfoss.local{path}"
+            )
+        )
+
+    login = api("/login", "--data-urlencode 'username=testuser' --data-urlencode 'password=testpass'")
+    assert login["success"]
+
+    registration = api("/source", f"--json '{json.dumps({
+        "title": "Test feed",
+        "spout": "spouts_rss_feed",
+        "url": "http://feed.local/rss.xml",
+    })}'")
+    assert registration["success"]
+
+    machine.succeed("systemctl start selfoss-update.service")
+
+    assert any(item["title"] == "${articleTitle}" for item in api("/items"))
+
+    machine.fail("curl --silent --fail http://selfoss.local/config.ini")
+  '';
+}
diff --git a/pkgs/by-name/se/selfoss/package.nix b/pkgs/by-name/se/selfoss/package.nix
index 395825f3e20f..443b41eac899 100644
--- a/pkgs/by-name/se/selfoss/package.nix
+++ b/pkgs/by-name/se/selfoss/package.nix
@@ -3,6 +3,7 @@
   stdenvNoCC,
   fetchurl,
   unzip,
+  nixosTests,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -31,6 +32,8 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru.tests.nixos = nixosTests.selfoss;
+
   meta = {
     description = "Web-based news feed (RSS/Atom) aggregator";
     homepage = "https://selfoss.aditu.de";
