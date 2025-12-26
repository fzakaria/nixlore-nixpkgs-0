From: "leo.ng" <137068225+chungyinleo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] qbt_go: init at v2.2.0
Date: Fri, 26 Dec 2025 18:45:16 +0000
Message-ID: <474398.patch.e01b873a4c9d@nixpkgs.nixlore.dev>
In-Reply-To: <474398@nixpkgs.nixlore.dev>
References: <474398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474398/commits/e01b873a4c9d2170b4510b4877bbf3d4f54f6fff
X-GitHub-Login: chungyinleo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add forgotten handle

qbt_go: update handling of package name conflict

Apply suggestions from code review

Co-authored-by: qzylinra <225773816+qzylinra@users.noreply.github.com>

fix suggestion
---
 pkgs/by-name/qb/qbt_go/package.nix | 44 ++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/qb/qbt_go/package.nix

diff --git a/pkgs/by-name/qb/qbt_go/package.nix b/pkgs/by-name/qb/qbt_go/package.nix
new file mode 100644
index 000000000000..fac9f50ad625
--- /dev/null
+++ b/pkgs/by-name/qb/qbt_go/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+
+buildGoModule rec {
+  pname = "qbt_go";
+  version = "2.2.0";
+
+  src = fetchFromGitHub {
+    owner = "ludviglundgren";
+    repo = "qbittorrent-cli";
+    tag = "v${version}";
+    hash = "sha256-7d5z/+948tfxkrs/s9Zv9guCCEIOuZhE9P954N4TD/g=";
+  };
+
+  vendorHash = "sha256-we4iI4s8PvBak67lTZZ3jLThQ3bqBhkEh3QRGcQgH80=";
+
+  postPatch = ''
+    substituteInPlace cmd/qbt/main.go \
+      --replace-fail 'Use:   "qbt"' 'Use:   "qbt_go"'
+    mv cmd/qbt cmd/qbt_go
+  '';
+
+  nativeBuildInputs = [ installShellFiles ];
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd qbt_go \
+      --bash <($out/bin/qbt_go completion bash) \
+      --zsh <($out/bin/qbt_go completion zsh) \
+      --fish <($out/bin/qbt_go completion fish)
+  '';
+
+  meta = {
+    description = "Cli to manage qBittorrent";
+    homepage = "https://github.com/ludviglundgren/qbittorrent-cli";
+    license = lib.licenses.mit;
+    platforms = with lib.platforms; linux ++ darwin;
+    maintainers = with lib.maintainers; [ chungyinleo ];
+    mainProgram = "qbt_go";
+  };
+}
