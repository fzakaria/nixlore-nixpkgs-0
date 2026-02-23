From: "yutakobayashidev" <hi@yutakobayashi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] keifu: init at 0.2.3
Date: Mon, 23 Feb 2026 05:00:31 +0000
Message-ID: <493216.patch.a37ec5fdcaf7@nixpkgs.nixlore.dev>
In-Reply-To: <493216@nixpkgs.nixlore.dev>
References: <493216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493216/commits/a37ec5fdcaf79518a010c4c2920b6ecbeba54d99
X-GitHub-Login: yutakobayashidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
---
 pkgs/by-name/ke/keifu/package.nix | 38 +++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ke/keifu/package.nix

diff --git a/pkgs/by-name/ke/keifu/package.nix b/pkgs/by-name/ke/keifu/package.nix
new file mode 100644
index 000000000000..9fe3f85c0d75
--- /dev/null
+++ b/pkgs/by-name/ke/keifu/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  pkg-config,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "keifu";
+  version = "0.2.3";
+
+  src = fetchFromGitHub {
+    owner = "trasta298";
+    repo = "keifu";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8fjR204Wa9LJa9JGQ1CRHDoiHei6P3J81RGgA0G77EA=";
+  };
+
+  cargoHash = "sha256-OhNT+IbR1A7QD03/I+ju2h1LArVPL47BnVmit3tNSOA=";
+
+  env.OPENSSL_NO_VENDOR = 1;
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "TUI tool for visualizing Git commit graphs";
+    homepage = "https://github.com/trasta298/keifu";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yutakobayashidev ];
+    mainProgram = "keifu";
+  };
+})
