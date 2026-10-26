From: "Prathik" <prathik94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] swytch: init at 1.6.0
Date: Mon, 26 Oct 2026 18:21:01 +0000
Message-ID: <579327.patch.98729699c3bc@nixpkgs.nixlore.dev>
In-Reply-To: <579327@nixpkgs.nixlore.dev>
References: <579327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579327/commits/98729699c3bc4d7131403ab94b88b9c47c93a64f
X-GitHub-Login: pk82869
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swytch/package.nix | 43 ++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/sw/swytch/package.nix

diff --git a/pkgs/by-name/sw/swytch/package.nix b/pkgs/by-name/sw/swytch/package.nix
new file mode 100644
index 000000000000..f61bcca1d7dc
--- /dev/null
+++ b/pkgs/by-name/sw/swytch/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoLatestModule,
+  fetchFromGitHub,
+}:
+# Swytch requires Go >= 1.27.0; use the latest Go toolchain
+# while nixpkgs' default Go builder is on an older version.
+buildGoLatestModule (finalAttrs: {
+  pname = "swytch";
+  version = "1.6.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "swytchdb";
+    repo = "swytch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Wpwfy5I90ZSjuwgoApnh2GliWdqqSB9/FSEyX8RGsf4=";
+  };
+
+  vendorHash = "sha256-rjX0bB4WsFS3T6ETdCH9P08jXSVshj5dmbfmkmVM4mA=";
+
+  subPackages = [ "." ];
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.Version=${finalAttrs.version}"
+  ];
+
+  meta = {
+    description = "Swytch is a leaderless, Redis-compatible cache with database-level consistency";
+    homepage = "https://github.com/swytchdb/swytch";
+    changelog = "https://github.com/swytchdb/swytch/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Plus;
+    mainProgram = "swytch";
+
+    maintainers = with lib.maintainers; [
+      pk82869
+      withinboredom
+    ];
+  };
+})
