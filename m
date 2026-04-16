From: "VZstless" <i@vzstless.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] stoolap: init at 0.3.7
Date: Thu, 16 Apr 2026 08:18:37 +0000
Message-ID: <510525.patch.c28c9ac34e26@nixpkgs.nixlore.dev>
In-Reply-To: <510525@nixpkgs.nixlore.dev>
References: <510525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510525/commits/c28c9ac34e26a0cc56a97ecbb40bccaffde8df7e
X-GitHub-Login: aiwao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stoolap/package.nix | 33 +++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/st/stoolap/package.nix

diff --git a/pkgs/by-name/st/stoolap/package.nix b/pkgs/by-name/st/stoolap/package.nix
new file mode 100644
index 000000000000..06ebd037c37b
--- /dev/null
+++ b/pkgs/by-name/st/stoolap/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  stdenv,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "stoolap";
+  version = "0.3.7";
+
+  src = fetchFromGitHub {
+    owner = "stoolap";
+    repo = "stoolap";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NfGs9TDyX+8hC2bCGJL0AWFd3C1joowT061vea5hxx0=";
+  };
+
+  cargoHash = "sha256-tzgxffwXd331Sz1xftXNBowqud29pKvbw+Epv01xOiQ=";
+
+  # On aarch64-darwin, dev target needs to set panic strategy to abort
+  # However this must be set while the flag `-Zpanic_abort_tests` is also set,
+  # which could only be done in Rust nightly toolchain.
+  doCheck = !(with stdenv.hostPlatform; isDarwin && isAarch64);
+
+  meta = {
+    description = "Modern Embedded SQL Database written in Rust";
+    homepage = "https://stoolap.io/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ VZstless ];
+    mainProgram = "stoolap";
+  };
+})
