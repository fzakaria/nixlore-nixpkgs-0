From: "yueyinqiu" <me@yueyinqiu.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] never-idle: init at 0.2.4
Date: Fri, 20 Nov 2026 09:53:11 +0000
Message-ID: <590786.patch.89c523b790c6@nixpkgs.nixlore.dev>
In-Reply-To: <590786@nixpkgs.nixlore.dev>
References: <590786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590786/commits/89c523b790c6433c3ba1c08d361c05053770ad18
X-GitHub-Login: yueyinqiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (deepseek-v4-pro)
---
 pkgs/by-name/ne/never-idle/package.nix | 43 ++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/ne/never-idle/package.nix

diff --git a/pkgs/by-name/ne/never-idle/package.nix b/pkgs/by-name/ne/never-idle/package.nix
new file mode 100644
index 000000000000..4fdc907d4239
--- /dev/null
+++ b/pkgs/by-name/ne/never-idle/package.nix
@@ -0,0 +1,43 @@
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
+  env.CGO_ENABLED = 0;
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
+  # for case-insensitive filesystems
+  postInstall = ''
+    mv "$out/bin/neveridle" "$out/bin/NeverIdle.tmp"
+    mv "$out/bin/NeverIdle.tmp" "$out/bin/NeverIdle"
+  '';
+
+  meta = {
+    description = "Periodically waste CPU, memory and network resources to keep servers alive";
+    homepage = "https://github.com/layou233/NeverIdle";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "NeverIdle";
+    maintainers = with lib.maintainers; [ yueyinqiu ];
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+  };
+})
