From: "yueyinqiu" <me@yueyinqiu.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] never-idle: init at 0.2.4
Date: Sat, 17 Oct 2026 10:32:45 +0000
Message-ID: <575205.patch.2227066f1745@nixpkgs.nixlore.dev>
In-Reply-To: <575205@nixpkgs.nixlore.dev>
References: <575205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575205/commits/2227066f17454a1acb8b3aa45ba2721db57d9769
X-GitHub-Login: yueyinqiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (deepseek-v4-pro)
---
 pkgs/by-name/ne/never-idle/package.nix | 38 ++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ne/never-idle/package.nix

diff --git a/pkgs/by-name/ne/never-idle/package.nix b/pkgs/by-name/ne/never-idle/package.nix
new file mode 100644
index 000000000000..2e93be405f84
--- /dev/null
+++ b/pkgs/by-name/ne/never-idle/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildGo127Module,
+  fetchFromGitHub,
+}:
+
+buildGo127Module (finalAttrs: {
+  pname = "never-idle";
+  version = "0.2.4";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "layou233";
+    repo = "NeverIdle";
+    tag = finalAttrs.version;
+    hash = "sha256-wk4a2f2lkBKq8x49/TBicCctiZDXxDFXmcTDfPPIxws=";
+  };
+
+  vendorHash = "sha256-SLCo6ctAJglg0T0hBN63fJQZFuc0RcK2rDLJn0I5S3o=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  postInstall = ''
+    mv "$out/bin/neveridle" "$out/bin/NeverIdle"
+  '';
+
+  meta = {
+    description = "Periodically waste CPU, memory and network resources to keep servers alive";
+    homepage = "https://github.com/layou233/NeverIdle";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "NeverIdle";
+    maintainers = with lib.maintainers; [ yueyinqiu ];
+  };
+})
