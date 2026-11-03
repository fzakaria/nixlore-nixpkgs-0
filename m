From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xorg-server: avoid reset after rejecting the first client
Date: Tue, 03 Nov 2026 01:57:16 +0000
Message-ID: <582513.patch.7760cdb9102e@nixpkgs.nixlore.dev>
In-Reply-To: <582513@nixpkgs.nixlore.dev>
References: <582513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582513/commits/7760cdb9102e0c71b0aadf39a1110d94e1316ce3
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../avoid-reset-after-rejected-client.patch   | 32 +++++++++++++++++++
 pkgs/by-name/xo/xorg-server/package.nix       |  1 +
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/xo/xorg-server/avoid-reset-after-rejected-client.patch

diff --git a/pkgs/by-name/xo/xorg-server/avoid-reset-after-rejected-client.patch b/pkgs/by-name/xo/xorg-server/avoid-reset-after-rejected-client.patch
new file mode 100644
index 000000000000..73fe3f5dd395
--- /dev/null
+++ b/pkgs/by-name/xo/xorg-server/avoid-reset-after-rejected-client.patch
@@ -0,0 +1,32 @@
+From 8c6fc1175b4badac48d224d66498b458da5f71ae Mon Sep 17 00:00:00 2001
+From: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
+Date: Mon, 2 Nov 2026 19:53:04 -0500
+Subject: [PATCH] dix: Avoid resetting after rejecting the first client
+
+ShouldDisconnectRemainingClients returns true for an empty client list,
+causing a rejected initial connection to reset or terminate the server.
+Return false when there are no authorized clients; CloseDownClient
+already handles the last authorized client disconnecting.
+
+Fixes: e167299f6050 ("xfixes: Add ClientDisconnectMode")
+---
+ dix/dispatch.c | 6 ++++++
+ 1 file changed, 6 insertions(+)
+
+diff --git a/dix/dispatch.c b/dix/dispatch.c
+index eaac39b7c..0d008e82f 100644
+--- a/dix/dispatch.c
++++ b/dix/dispatch.c
+@@ -437,6 +437,12 @@ ShouldDisconnectRemainingClients(void)
+ {
+     int i;
+ 
++    /* Closing the last authorized client already handles the zero-client case.
++     * Rejecting an unauthorized connection must not trigger a reset.
++     */
++    if (nClients == 0)
++        return FALSE;
++
+     for (i = 1; i < currentMaxClients; i++) {
+         if (clients[i]) {
+             if (!XFixesShouldDisconnectClient(clients[i]))
diff --git a/pkgs/by-name/xo/xorg-server/package.nix b/pkgs/by-name/xo/xorg-server/package.nix
index f5731276d101..6f7093003f16 100644
--- a/pkgs/by-name/xo/xorg-server/package.nix
+++ b/pkgs/by-name/xo/xorg-server/package.nix
@@ -82,6 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://gitlab.freedesktop.org/xorg/xserver/-/commit/a10192e7c3237a707e9bb712a566e2f14415dddd.patch";
       hash = "sha256-vtloUZrdtQ9L56KhNy7m3praW9KmeMmwVGM+rX5EmUw=";
     })
+    ./avoid-reset-after-rejected-client.patch
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     ./darwin/bundle_main.patch
