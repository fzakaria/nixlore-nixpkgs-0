From: "Sebastian Mossburger" <sebastian-markgraf@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cargo-sort-derives: init at 0.12.0
Date: Tue, 28 Oct 2025 10:00:10 +0000
Message-ID: <456417.patch.b6d22e5e8f29@nixpkgs.nixlore.dev>
In-Reply-To: <456417@nixpkgs.nixlore.dev>
References: <456417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456417/commits/b6d22e5e8f29deb5d89cfcf9e3f6d094c91b8df0
X-GitHub-Login: sebimarkgraf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ca/cargo-sort-derives/package.nix | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargo-sort-derives/package.nix

diff --git a/pkgs/by-name/ca/cargo-sort-derives/package.nix b/pkgs/by-name/ca/cargo-sort-derives/package.nix
new file mode 100644
index 000000000000..44134d761a05
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-sort-derives/package.nix
@@ -0,0 +1,27 @@
+{
+  fetchFromGitHub,
+  lib,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cargo-sort-derives";
+  version = "0.12.0";
+
+  src = fetchFromGitHub {
+    owner = "lusingander";
+    repo = "cargo-sort-derives";
+    tag = "v${version}";
+    hash = "sha256-91sfRTMcI2/MyTrv+uJmhqfL4KUAc6//yzRR9FxvPHo=";
+  };
+
+  cargoHash = "sha256-kQTAYBb/xhrfO3PSJvnZrZKr6B3fgtlElf1mNCSf7eg=";
+
+  meta = {
+    description = "Cargo subcommand to sort derive attributes";
+    mainProgram = "cargo-sort-derives";
+    homepage = "https://lusingander.github.io/cargo-sort-derives/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sebimarkgraf ];
+  };
+}
