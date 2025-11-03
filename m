From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cocoon: init at 0.5.0
Date: Mon, 03 Nov 2025 08:47:36 +0000
Message-ID: <458034.patch.5efbfb6b0210@nixpkgs.nixlore.dev>
In-Reply-To: <458034@nixpkgs.nixlore.dev>
References: <458034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458034/commits/5efbfb6b02107937765cc264c6494e9a22499d85
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cocoon/package.nix | 36 ++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/co/cocoon/package.nix

diff --git a/pkgs/by-name/co/cocoon/package.nix b/pkgs/by-name/co/cocoon/package.nix
new file mode 100644
index 000000000000..35948e1380cb
--- /dev/null
+++ b/pkgs/by-name/co/cocoon/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "cocoon";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "haileyok";
+    repo = "cocoon";
+    tag = finalAttrs.version;
+    hash = "sha256-9gJj+edTGkQsHH72F2f7A6EWDet+k38+8UZ1KN2UGT0=";
+  };
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${finalAttrs.version}"
+  ];
+
+  vendorHash = "sha256-5WnME+AVrXfvHX2yPbFoL6QgZoCMAJmBj47OM7miOfc=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "ATProtocol Personal Data Server written in Go with a SQLite block and blob store";
+    changelog = "https://github.com/haileyok/cocoon/releases/${finalAttrs.version}";
+    homepage = "https://github.com/haileyok/cocoon";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ isabelroses ];
+    mainProgram = "cocoon";
+  };
+})
