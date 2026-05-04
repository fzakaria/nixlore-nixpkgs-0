From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] reaction.plugins.reaction-plugin-nftables: init
Date: Mon, 04 May 2026 20:25:43 +0000
Message-ID: <516622.patch.af463e6ac3ee@nixpkgs.nixlore.dev>
In-Reply-To: <516622@nixpkgs.nixlore.dev>
References: <516622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516622/commits/af463e6ac3eef4062c34abbb5a9f2ebab8a11da7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../reaction/plugins/reaction-plugin-nftables.nix  | 14 ++++++++++++++
 1 file changed, 14 insertions(+)
 create mode 100644 pkgs/by-name/re/reaction/plugins/reaction-plugin-nftables.nix

diff --git a/pkgs/by-name/re/reaction/plugins/reaction-plugin-nftables.nix b/pkgs/by-name/re/reaction/plugins/reaction-plugin-nftables.nix
new file mode 100644
index 000000000000..5fb7abb92d33
--- /dev/null
+++ b/pkgs/by-name/re/reaction/plugins/reaction-plugin-nftables.nix
@@ -0,0 +1,14 @@
+{
+  nftables,
+  pkg-config,
+  rustPlatform,
+  reaction,
+  ...
+}:
+reaction.mkReactionPlugin "reaction-plugin-nftables" {
+  buildInputs = [ nftables ];
+  nativeBuildInputs = [
+    rustPlatform.bindgenHook
+    pkg-config
+  ];
+}
