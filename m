From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chasquid: init at 1.19.0
Date: Mon, 07 Sep 2026 23:11:16 +0000
Message-ID: <561077.patch.8bfe48509402@nixpkgs.nixlore.dev>
In-Reply-To: <561077@nixpkgs.nixlore.dev>
References: <561077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561077/commits/8bfe485094029c53d249d19459270fd210419bbf
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chasquid/package.nix | 37 ++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ch/chasquid/package.nix

diff --git a/pkgs/by-name/ch/chasquid/package.nix b/pkgs/by-name/ch/chasquid/package.nix
new file mode 100644
index 000000000000..42abb0508f42
--- /dev/null
+++ b/pkgs/by-name/ch/chasquid/package.nix
@@ -0,0 +1,37 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "chasquid";
+  version = "1.19.0";
+
+  src = fetchFromGitHub {
+    owner = "albertito";
+    repo = "chasquid";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bx3DQJptamUuZaQhTmjb0g4wuRUxLm8SvntELiBQhyM=";
+  };
+
+  vendorHash = "sha256-A/70Mfh0hFXRn2Xcjbs5K7jEcpm0ZQaVLOqTns7vN88=";
+
+  ldflags = [ "-X main.version=v${finalAttrs.version}" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "SMTP (email) server with a focus on simplicity, security, and ease of operation";
+    homepage = "https://blitiri.com.ar/p/chasquid/";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    mainProgram = "chasquid";
+    maintainers = with lib.maintainers; [
+      ThinkChaos
+    ];
+  };
+})
