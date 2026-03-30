From: "Kevin Pita" <gitkevin@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] helm-tui: init at 0.5.2
Date: Mon, 30 Mar 2026 16:11:36 +0000
Message-ID: <505040.patch.cb507eb1ce1f@nixpkgs.nixlore.dev>
In-Reply-To: <505040@nixpkgs.nixlore.dev>
References: <505040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505040/commits/cb507eb1ce1f50bc9a7bf115db8600e4ffbd5ef0
X-GitHub-Login: kevinpita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helm-tui/package.nix | 32 ++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/he/helm-tui/package.nix

diff --git a/pkgs/by-name/he/helm-tui/package.nix b/pkgs/by-name/he/helm-tui/package.nix
new file mode 100644
index 000000000000..261e4bf375ed
--- /dev/null
+++ b/pkgs/by-name/he/helm-tui/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "helm-tui";
+  version = "0.5.2";
+
+  src = fetchFromGitHub {
+    owner = "pidanou";
+    repo = "helm-tui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VKMDMZnbLsxhSy5YP5wfXdts+4SrZxyDUw0ii0dGe4Q=";
+  };
+
+  vendorHash = "sha256-2uQswNCcJ+jtxEy3Nk3VWENCPOaGK8rhvbH9bHQfClE=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Simple terminal UI for Helm";
+    homepage = "https://github.com/pidanou/helm-tui";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kevinpita ];
+    mainProgram = "helm-tui";
+  };
+})
