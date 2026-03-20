From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metropolis: init at 0.1.3
Date: Fri, 20 Mar 2026 05:49:49 +0000
Message-ID: <501525.patch.64e594318667@nixpkgs.nixlore.dev>
In-Reply-To: <501525@nixpkgs.nixlore.dev>
References: <501525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501525/commits/64e594318667d8d305c73b682156c0c477f0f5c0
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metropolis/package.nix | 48 ++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/me/metropolis/package.nix

diff --git a/pkgs/by-name/me/metropolis/package.nix b/pkgs/by-name/me/metropolis/package.nix
new file mode 100644
index 000000000000..aad950cd8879
--- /dev/null
+++ b/pkgs/by-name/me/metropolis/package.nix
@@ -0,0 +1,48 @@
+{
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "metropolis";
+  version = "0.1.3";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "5c0";
+    repo = "metropolis";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Z8+FVSkEDMQhRKqpP1g2eLvpXzaQC0hcmrX3Ht/P5yI=";
+  };
+
+  cargoHash = "sha256-H/yiasZAx5wdr2OlTLEewH+tgdi0QP9NkeUnLu+XuDc=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+  meta = {
+    description = "Cyberpunk system monitor";
+    longDescription = ''
+      "The year is 20XX. Your processes aren't just rows in a table.
+      They're the residents.  Your CPU isn't just silicon.  It's the
+      infrastructure.  And the city?  The city is breathing."
+
+      Metropolis is a high-performance, narrative-driven system
+      monitor built for the terminal.  It transcends traditional
+      hardware monitoring by transforming raw kernel metrics into a
+      living, breathing Cyberpunk Skyline.
+
+      Every flicker of a neon sign, every shuttle streaking across the
+      sky, and every drop of rain is a direct reflection of your
+      system's heartbeat.
+    '';
+    homepage = "https://github.com/5c0/metropolis";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "metropolis";
+  };
+})
