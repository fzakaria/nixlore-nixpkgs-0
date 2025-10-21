From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aimssh: init at 0.1.1
Date: Tue, 21 Oct 2025 05:10:08 +0000
Message-ID: <454093.patch.c0b25c9b1f4f@nixpkgs.nixlore.dev>
In-Reply-To: <454093@nixpkgs.nixlore.dev>
References: <454093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454093/commits/c0b25c9b1f4ff71d74e36f82eaf03b34215f52b1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/aimssh/package.nix | 36 ++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ai/aimssh/package.nix

diff --git a/pkgs/by-name/ai/aimssh/package.nix b/pkgs/by-name/ai/aimssh/package.nix
new file mode 100644
index 000000000000..29626b0758fe
--- /dev/null
+++ b/pkgs/by-name/ai/aimssh/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "aimssh";
+  version = "0.1.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "sairash";
+    repo = "aimssh";
+    tag = finalAttrs.version;
+    hash = "sha256-MNFVpUqBY+7l2TMJBIE8WT/mbRclkJe8UMtVdsQa760=";
+  };
+
+  vendorHash = "sha256-5yDkvMvqm3p3RUPLc/kv9B6YNrc5tDulrhqsLSA4xSs=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "SSH Pomodoro";
+    homepage = "https://github.com/sairash/aimssh";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "pomossh";
+  };
+})
