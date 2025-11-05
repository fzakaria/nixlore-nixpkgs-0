From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parlance: init at 0-unstable-2025-11-09
Date: Wed, 05 Nov 2025 01:53:24 +0000
Message-ID: <458687.patch.ed0296be6a99@nixpkgs.nixlore.dev>
In-Reply-To: <458687@nixpkgs.nixlore.dev>
References: <458687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458687/commits/ed0296be6a994b72e2aeaa53681c997958aadd0b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parlance/package.nix | 40 ++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/pa/parlance/package.nix

diff --git a/pkgs/by-name/pa/parlance/package.nix b/pkgs/by-name/pa/parlance/package.nix
new file mode 100644
index 000000000000..898c49b3b417
--- /dev/null
+++ b/pkgs/by-name/pa/parlance/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "parlance";
+  version = "0-unstable-2025-11-09";
+
+  __structuredAttrs = true;
+  # Tests bind servers to localhost
+  __darwinAllowLocalNetworking = true;
+
+  src = fetchFromGitHub {
+    owner = "buyukakyuz";
+    repo = "parlance";
+    rev = "e663c3bec86faf9b2eb0a1df30e287797571776f";
+    hash = "sha256-4OG2MZkLoQua4ehiEW3whOIBWfjtxRYOx4QwXgsmEhE=";
+  };
+
+  cargoHash = "sha256-P4VDLSbshdeWlYCoJxLzlmpUYP9cq3EXc3KYesTvHLs=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Peer-to-peer messaging with LAN multicast or bootstrap server discovery";
+    homepage = "https://github.com/buyukakyuz/parlance";
+    license = lib.licenses.unfree; # https://github.com/buyukakyuz/parlance/issues/1
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "parlance";
+  };
+}
