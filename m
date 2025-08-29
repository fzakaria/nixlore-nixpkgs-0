From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/tests/opensnitch: assert ebpf modules are loaded successfully
Date: Fri, 29 Aug 2025 16:46:53 +0000
Message-ID: <438316.patch.584d4e417ee6@nixpkgs.nixlore.dev>
In-Reply-To: <438316@nixpkgs.nixlore.dev>
References: <438316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438316/commits/584d4e417ee6f388163f9b2a4a872eec54b49d11
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/opensnitch.nix | 25 ++++++++++++++++++-------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/opensnitch.nix b/nixos/tests/opensnitch.nix
index 14689adf47a4..0e97717f45bd 100644
--- a/nixos/tests/opensnitch.nix
+++ b/nixos/tests/opensnitch.nix
@@ -71,13 +71,24 @@ in
     server.wait_for_unit("caddy.service")
     server.wait_for_open_port(80)
   ''
-  + lib.concatLines (
-    map (m: ''
-      client_blocked_${m}.wait_for_unit("opensnitchd.service")
-      client_blocked_${m}.fail("curl http://server")
+  + (
+    lib.concatLines (
+      map (m: ''
+        client_blocked_${m}.wait_for_unit("opensnitchd.service")
+        client_blocked_${m}.fail("curl http://server")
 
-      client_allowed_${m}.wait_for_unit("opensnitchd.service")
-      client_allowed_${m}.succeed("curl http://server")
-    '') monitorMethods
+        client_allowed_${m}.wait_for_unit("opensnitchd.service")
+        client_allowed_${m}.succeed("curl http://server")
+      '') monitorMethods
+    )
+    + ''
+      # make sure the kernel modules were actually properly loaded
+      client_blocked_ebpf.succeed(r"journalctl -u opensnitchd --grep '\[eBPF\] module loaded: /nix/store/.*/etc/opensnitchd/opensnitch\.o'")
+      client_blocked_ebpf.succeed(r"journalctl -u opensnitchd --grep '\[eBPF\] module loaded: /nix/store/.*/etc/opensnitchd/opensnitch-procs\.o'")
+      client_blocked_ebpf.succeed(r"journalctl -u opensnitchd --grep '\[eBPF\] module loaded: /nix/store/.*/etc/opensnitchd/opensnitch-dns\.o'")
+      client_allowed_ebpf.succeed(r"journalctl -u opensnitchd --grep '\[eBPF\] module loaded: /nix/store/.*/etc/opensnitchd/opensnitch\.o'")
+      client_allowed_ebpf.succeed(r"journalctl -u opensnitchd --grep '\[eBPF\] module loaded: /nix/store/.*/etc/opensnitchd/opensnitch-procs\.o'")
+      client_allowed_ebpf.succeed(r"journalctl -u opensnitchd --grep '\[eBPF\] module loaded: /nix/store/.*/etc/opensnitchd/opensnitch-dns\.o'")
+    ''
   );
 }
