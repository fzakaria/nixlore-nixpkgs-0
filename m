From: "Lily" <voidlily@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] stakk: init at 1.15.0
Date: Thu, 14 May 2026 22:14:34 +0000
Message-ID: <520225.patch.65500922f1d8@nixpkgs.nixlore.dev>
In-Reply-To: <520225@nixpkgs.nixlore.dev>
References: <520225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520225/commits/65500922f1d8813e226347072782fcf97bc1f8ed
X-GitHub-Login: voidlily
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/glennib/stakk
---
 pkgs/by-name/st/stakk/package.nix | 37 +++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/st/stakk/package.nix

diff --git a/pkgs/by-name/st/stakk/package.nix b/pkgs/by-name/st/stakk/package.nix
new file mode 100644
index 000000000000..626edd724693
--- /dev/null
+++ b/pkgs/by-name/st/stakk/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "stakk";
+  version = "1.15.0";
+
+  src = fetchFromGitHub {
+    owner = "glennib";
+    repo = "stakk";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rui/Gc21tvy9Kv56UOoErwe0b73YOtP+ggAuKpDY90o=";
+  };
+
+  cargoHash = "sha256-zypOfxYFfrp3u2+pLNFQNtqXMn01MX4Q2HlBjkZH3r8=";
+
+  useNextest = true;
+
+  passthru.updateScript = nix-update-script { };
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Bridge Jujutsu (jj) bookmarks to GitHub stacked pull requests";
+    homepage = "https://github.com/glennib/stakk";
+    changelog = "https://github.com/glennib/stakk/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ voidlily ];
+    mainProgram = "stakk";
+  };
+})
