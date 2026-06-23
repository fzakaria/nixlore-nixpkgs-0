From: "Ken Tobias" <634380+l1a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] retch: init at 0.3.22
Date: Tue, 23 Jun 2026 22:34:37 +0000
Message-ID: <534754.patch.5c3223dd4d60@nixpkgs.nixlore.dev>
In-Reply-To: <534754@nixpkgs.nixlore.dev>
References: <534754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534754/commits/5c3223dd4d6073cb88f1e36ee00fa4f0d6634de9
X-GitHub-Login: l1a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/retch/package.nix | 53 +++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/re/retch/package.nix

diff --git a/pkgs/by-name/re/retch/package.nix b/pkgs/by-name/re/retch/package.nix
new file mode 100644
index 000000000000..17281a57d610
--- /dev/null
+++ b/pkgs/by-name/re/retch/package.nix
@@ -0,0 +1,53 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, pkg-config
+, installShellFiles
+, mandown
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "retch";
+  version = "0.3.22";
+
+  src = fetchFromGitHub {
+    owner = "l1a";
+    repo = "retch";
+    rev = "v${version}";
+    hash = "sha256-koKT/pk1wLBhnu2TmzG0c2XmiTz6wJ3qDLdm1a3RUB8=";
+  };
+
+  cargoHash = "sha256-YMPoKz1gr/yxgEwnVYCLfvesZXp9m2avqpbiMtFvbl4=";
+
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+    mandown
+  ];
+
+  postBuild = ''
+    # Generate man page
+    DATE="June 2026"
+    mandown docs/retch.1.md RETCH 1 | sed -e 's/\\fB\\fB/\\fB/g' -e 's/\\fP\\fP/\\fP/g' -e "s/\\.TH \"RETCH\" 1/\\.TH \"RETCH\" \"1\" \"$DATE\" \"retch ${version}\" \"System Information Fetcher\"/" > docs/retch.1
+  '';
+
+  postInstall = ''
+    # Install man page
+    installManPage docs/retch.1
+
+    # Generate and install shell completions
+    installShellCompletion --cmd retch \
+      --bash <($out/bin/retch --completions bash) \
+      --zsh <($out/bin/retch --completions zsh) \
+      --fish <($out/bin/retch --completions fish)
+  '';
+
+  meta = with lib; {
+    description = "A fast, feature-rich system information fetcher written in Rust";
+    homepage = "https://github.com/l1a/retch";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ ];
+    mainProgram = "retch";
+    platforms = platforms.unix ++ platforms.windows;
+  };
+}
