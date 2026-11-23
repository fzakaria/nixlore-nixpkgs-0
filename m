From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailcat: 0.7.0 -> 0.8.0
Date: Mon, 23 Nov 2026 10:30:59 +0000
Message-ID: <592059.patch.fdd1f9c1d44f@nixpkgs.nixlore.dev>
In-Reply-To: <592059@nixpkgs.nixlore.dev>
References: <592059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592059/commits/fdd1f9c1d44f3c4619859740ff4bb65e002f9253
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tailscale/tailcat/compare/v0.7.0...v0.8.0
Changelog: https://github.com/tailscale/tailcat/blob/v0.8.0/CHANGELOG.md

Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 .../network-up-before-first-netcheck.patch    | 29 -------------------
 pkgs/by-name/ta/tailcat/package.nix           | 14 ++-------
 2 files changed, 3 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/by-name/ta/tailcat/network-up-before-first-netcheck.patch

diff --git a/pkgs/by-name/ta/tailcat/network-up-before-first-netcheck.patch b/pkgs/by-name/ta/tailcat/network-up-before-first-netcheck.patch
deleted file mode 100644
index 51b3e04bfe12..000000000000
--- a/pkgs/by-name/ta/tailcat/network-up-before-first-netcheck.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-Mark magicsock's network up before SetPrivateKey starts the first netcheck.
-
-With no non-loopback interface (e.g. the Nix build sandbox) the engine
-starts with magicsock's network down. SetPrivateKey and SetDERPMap kick
-off endpoint updates in the background, and if one of them runs before
-the later SetNetworkUp(true), updateNetInfo bails out on networkDown()
-without ever picking a home DERP. A server then is not reachable over
-DERP until the periodic re-STUN 20-26s later, and clients give up after
-10s with "tailcat Ping: context deadline exceeded".
-
-diff --git a/tailcat.go b/tailcat.go
---- a/tailcat.go
-+++ b/tailcat.go
-@@ -1577,6 +1577,7 @@ func (lb *locoBackend) Start() error {
- 	mc := lb.sys.MagicSock.Get()
- 	lb.logf("disco pub key: %v", mc.DiscoPublicKey())
- 
-+	mc.SetNetworkUp(true)
- 	mc.SetPrivateKey(lb.priv)
- 	mc.SetDERPMap(lb.dm)
- 
-@@ -1632,7 +1633,6 @@ func (lb *locoBackend) Start() error {
- 	mc.SetNetworkMap(nm.SelfNode, nm.Peers)
- 	e.SetSelfNode(nm.SelfNode)
- 	lb.sys.Netstack.Get().UpdateNetstackIPs(nm)
--	mc.SetNetworkUp(true)
- 	lb.logf("NetworkMap: %v", logger.AsJSON(nm))
- 
- 	// Install the live per-peer config sources. WireGuard peers are
diff --git a/pkgs/by-name/ta/tailcat/package.nix b/pkgs/by-name/ta/tailcat/package.nix
index 89173f2e91ac..c27dddb6e396 100644
--- a/pkgs/by-name/ta/tailcat/package.nix
+++ b/pkgs/by-name/ta/tailcat/package.nix
@@ -8,7 +8,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "tailcat";
-  version = "0.7.0";
+  version = "0.8.0";
 
   __structuredAttrs = true;
 
@@ -16,18 +16,10 @@ buildGo127Module (finalAttrs: {
     owner = "tailscale";
     repo = "tailcat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Hue5NZAmAf8mxFqgoDcjt7YHiROeudpAoanxSFnZkTk=";
+    hash = "sha256-4XpH5YA9CrJrXBuAth6LlBm5DgYIa9fcB/ABNUUm+Sg=";
   };
 
-  patches = [
-    # The sandbox has no non-loopback interface, so magicsock starts with
-    # its network down. The server's first netcheck can then run before
-    # SetNetworkUp(true) and it never picks a home DERP, which makes the
-    # e2e tests time out on "tailcat Ping: context deadline exceeded".
-    ./network-up-before-first-netcheck.patch
-  ];
-
-  vendorHash = "sha256-yfOl/gWIijLlqchXFiTRZ7vlgS/kn0xOmv52TFMYs+E=";
+  vendorHash = "sha256-KBk5C52OoLe6sWisAuYaoYZF4mPuddEBqSOLaMegL4E=";
 
   subPackages = [ "cmd/tailcat" ];
 
