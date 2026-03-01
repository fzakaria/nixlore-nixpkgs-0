From: "pinpox" <git@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] groups-relay: init at 0-unstable-2025-05-10
Date: Sun, 01 Mar 2026 22:05:57 +0000
Message-ID: <495628.patch.5022f3accac4@nixpkgs.nixlore.dev>
In-Reply-To: <495628@nixpkgs.nixlore.dev>
References: <495628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495628/commits/5022f3accac4425a46d1d79dad521e7e74e364e6
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/groups-relay/package.nix | 27 ++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/gr/groups-relay/package.nix

diff --git a/pkgs/by-name/gr/groups-relay/package.nix b/pkgs/by-name/gr/groups-relay/package.nix
new file mode 100644
index 000000000000..a4c2b7917119
--- /dev/null
+++ b/pkgs/by-name/gr/groups-relay/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule {
+  pname = "groups-relay";
+  version = "0-unstable-2025-05-10";
+
+  src = fetchFromGitHub {
+    owner = "max21dev";
+    repo = "groups-relay";
+    rev = "f7f81d4daf9b2d5fb12e04e9081cf2e307763508";
+    hash = "sha256-2my17kgpL+5dROB3iQN2SAe9jTPDRHPvW0QIwFun0vg=";
+  };
+
+  vendorHash = "sha256-oZgku/7KA/V3IiSH7LnJPSk2mBy3Y3RmypuGDo1d7VA=";
+
+  meta = {
+    description = "NIP-29 group chat relay for Nostr, built on khatru and relay29";
+    homepage = "https://github.com/max21dev/groups-relay";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pinpox ];
+    mainProgram = "groups-relay";
+  };
+}
