From: "goobertony" <tonygameing@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] meowfetch: init at 1.0.1
Date: Tue, 30 Jun 2026 12:52:37 +0000
Message-ID: <537048.patch.a07ba2e98791@nixpkgs.nixlore.dev>
In-Reply-To: <537048@nixpkgs.nixlore.dev>
References: <537048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537048/commits/a07ba2e98791da8f45fd411b91c954aeab174d7b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c3dc4f0cbbf8dc64500f66f75a836a10e413c9a0)
---
 pkgs/by-name/me/meowfetch/package.nix | 34 +++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/me/meowfetch/package.nix

diff --git a/pkgs/by-name/me/meowfetch/package.nix b/pkgs/by-name/me/meowfetch/package.nix
new file mode 100644
index 000000000000..a147cbd3afbe
--- /dev/null
+++ b/pkgs/by-name/me/meowfetch/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "meowfetch";
+  version = "1.0.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "faynopi";
+    repo = "meowfetch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5nUogUYc25FPQKY9oIU2bmOpgWN8bCoxEhRJQfEZOcM=";
+  };
+
+  vendorHash = "sha256-PnkXXNr+kIige1YB/vEG+sYI0X/rr+6Gtcnb0rW4YK0=";
+
+  ldflags = [ "-s" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Minimal system information fetcher program written in go";
+    homepage = "https://github.com/faynopi/meowfetch";
+    changelog = "https://github.com/faynopi/meowfetch/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [goobertony ];
+    mainProgram = "meowfetch";
+  };
+})
