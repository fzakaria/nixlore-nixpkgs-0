From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pumpkin: init at 0-unstable-2026-05-30
Date: Thu, 23 Apr 2026 03:03:55 +0000
Message-ID: <512627.patch.ccaab80168aa@nixpkgs.nixlore.dev>
In-Reply-To: <512627@nixpkgs.nixlore.dev>
References: <512627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512627/commits/ccaab80168aabc1e42abebdfd68f18aaf7005de9
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pumpkin: fix version string

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 pkgs/by-name/pu/pumpkin/package.nix | 40 +++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/pu/pumpkin/package.nix

diff --git a/pkgs/by-name/pu/pumpkin/package.nix b/pkgs/by-name/pu/pumpkin/package.nix
new file mode 100644
index 000000000000..d9bebe62e583
--- /dev/null
+++ b/pkgs/by-name/pu/pumpkin/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "pumpkin";
+  version = "0-unstable-2026-06-02";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Pumpkin-MC";
+    repo = "Pumpkin";
+    rev = "24e3b597121eda31cf25cc94e42cc4d823a94123";
+    hash = "sha256-SQpsYI2YZ93xsDMr69vnuGwH+GsXMeEtZFacDmWsSHY=";
+  };
+
+  cargoHash = "sha256-9C90MdGbFEhminPvrZIqQ0o6nJPdO42Lqrxpl/sKUbs=";
+
+  meta = {
+    description = "Modern OSS Minecraft server in Rust";
+    longDescription = ''
+      Pumpkin is a server built from the ground-up. Its plugin system uses WebAssembly
+      as a sandboxed plugin runtime. Unlike traditional JVM-based servers such as Vanilla, Spigot, or Paper,
+      Pumpkin compiles to a single native executable with no Java runtime
+      dependency, achieving startup times around 5 milliseconds, idle memory
+      usage around 100MB, and near-zero CPU overhead at idle. It is fully
+      multi-threaded, and supports both Java Edition and Bedrock Edition clients
+      natively.
+    '';
+    homepage = "https://pumpkinmc.org/";
+    changelog = "https://github.com/Pumpkin-MC/Pumpkin/commit/${finalAttrs.src.rev}";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "pumpkin";
+    maintainers = with lib.maintainers; [ philocalyst ];
+    platforms = lib.platforms.all;
+  };
+})
