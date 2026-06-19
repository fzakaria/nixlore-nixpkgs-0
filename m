From: "TheCodedKid" <samuel.raumin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zerostack: init at 1.5.0
Date: Fri, 19 Jun 2026 11:01:01 +0000
Message-ID: <533263.patch.f6abc3bd965a@nixpkgs.nixlore.dev>
In-Reply-To: <533263@nixpkgs.nixlore.dev>
References: <533263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533263/commits/f6abc3bd965ae54ad4af54e47f3cb9bc5e82053a
X-GitHub-Login: TheCodedKid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 4.8 <noreply@anthropic.com>
---
 maintainers/maintainer-list.nix       |  6 +++
 pkgs/by-name/ze/zerostack/package.nix | 56 +++++++++++++++++++++++++++
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/ze/zerostack/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 14f2417297a4..3865fd4561d9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -27742,6 +27742,12 @@
     githubId = 3512122;
     keys = [ { fingerprint = "5F29 132D EFA8 5DA0 B598  5BF2 5941 754C 1CDE 33BB"; } ];
   };
+  TheCodedKid = {
+    name = "Samuel";
+    email = "samuel.raumin@gmail.com";
+    github = "TheCodedKid";
+    githubId = 15819181;
+  };
   TheColorman = {
     name = "colorman";
     email = "nixpkgs@colorman.me";
diff --git a/pkgs/by-name/ze/zerostack/package.nix b/pkgs/by-name/ze/zerostack/package.nix
new file mode 100644
index 000000000000..fdf942b5eff6
--- /dev/null
+++ b/pkgs/by-name/ze/zerostack/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  mold,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "zerostack";
+  version = "1.5.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "gi-dellav";
+    repo = "zerostack";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CLBb7SaSaE4kpQqTOWdjneg9smszE5uJfvNJ8fQDmrg=";
+  };
+
+  cargoHash = "sha256-qBKvYXLmAMj42/ZAgxWHgRFZwzEYaY8biiUwqt/TEyo=";
+
+  nativeBuildInputs = [
+    pkg-config
+    mold
+  ];
+
+  buildInputs = [ openssl ];
+
+  # needs HOME for test run
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  # tests share a global TODO_LIST mutex and race under parallelism
+  dontUseCargoParallelTests = true;
+  checkFlags = [ "--test-threads=1" ];
+
+  buildFeatures = [
+    "acp"
+    "memory"
+    "multithread"
+  ];
+
+  meta = {
+    description = "Minimalistic coding agent written in Rust, optimized for memory footprint and performance";
+    homepage = "https://github.com/gi-dellav/zerostack";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ TheCodedKid ];
+    mainProgram = "zerostack";
+    platforms = lib.platforms.unix;
+  };
+})
