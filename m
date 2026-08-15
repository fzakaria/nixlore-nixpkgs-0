From: "Ellian Carlos" <elliancarlos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mnemon: init at 0.2.14
Date: Sat, 15 Aug 2026 03:38:08 +0000
Message-ID: <552871.patch.7b6ecb28609a@nixpkgs.nixlore.dev>
In-Reply-To: <552871@nixpkgs.nixlore.dev>
References: <552871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552871/commits/7b6ecb28609a8d2d0248c30fe90e8783b2a7ced8
X-GitHub-Login: EllianCarlos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mn/mnemon/package.nix | 41 ++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/mn/mnemon/package.nix

diff --git a/pkgs/by-name/mn/mnemon/package.nix b/pkgs/by-name/mn/mnemon/package.nix
new file mode 100644
index 000000000000..57cdc98be355
--- /dev/null
+++ b/pkgs/by-name/mn/mnemon/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "mnemon";
+  version = "0.2.14";
+
+  src = fetchFromGitHub {
+    owner = "mnemon-dev";
+    repo = "mnemon";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ayktynhKxXcow7tdUxFIl0xz+U3kJ9FiiZiMWwraHfI=";
+  };
+
+  vendorHash = "sha256-X2PBHKUnPmb4i7XOiHZqhY5/WMEHchbpDhDJuTyGl9k=";
+
+  __structuredAttrs = true;
+
+  ldflags = [
+    "-s"
+    "-X github.com/mnemon-dev/mnemon/cmd.version=${finalAttrs.version}"
+  ];
+
+  # The repository also holds test helpers (e.g. fakeprovider, trace) and
+  # long-running, timing-sensitive test packages that do not belong in a
+  # sandboxed build.
+  subPackages = [ "." ];
+
+  meta = {
+    description = "LLM-supervised persistent memory for AI agents";
+    homepage = "https://github.com/mnemon-dev/mnemon#readme";
+    changelog = "https://github.com/mnemon-dev/mnemon/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix;
+    mainProgram = "mnemon";
+    maintainers = with lib.maintainers; [ EllianCarlos ];
+  };
+})
