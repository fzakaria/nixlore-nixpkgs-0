From: "Jules Tamagnan" <jtamagnan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] render-cli: init at 2.5.0
Date: Sun, 02 Nov 2025 22:47:59 +0000
Message-ID: <457928.patch.d4af8731471a@nixpkgs.nixlore.dev>
In-Reply-To: <457928@nixpkgs.nixlore.dev>
References: <457928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457928/commits/d4af8731471a0b4c253827de985648aac52afa8c
X-GitHub-Login: jtamagnan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/render-cli/package.nix | 41 ++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/re/render-cli/package.nix

diff --git a/pkgs/by-name/re/render-cli/package.nix b/pkgs/by-name/re/render-cli/package.nix
new file mode 100644
index 000000000000..4a83a34d0664
--- /dev/null
+++ b/pkgs/by-name/re/render-cli/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+
+buildGoModule rec {
+  pname = "render-cli";
+  version = "2.5.0";
+
+  src = fetchFromGitHub {
+    owner = "render-oss";
+    repo = "cli";
+    rev = "v${version}";
+    hash = "sha256-nOcgDTFngeO7xKB7e9oLtAGD/ZpQqw++CGjvJRu+PUI=";
+  };
+
+  vendorHash = "sha256-Kd4qbBwk4U/LIkfwQopMqN5DqKHN5BMCMYWSR+OSKN0=";
+
+  # Tests require network access
+  doCheck = false;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/render-oss/cli/pkg/cfg.Version=${version}"
+  ];
+
+  postInstall = ''
+    mv $out/bin/cli $out/bin/render
+  '';
+
+  meta = {
+    description = "Official command-line interface for Render cloud hosting platform";
+    homepage = "https://github.com/render-oss/cli";
+    changelog = "https://github.com/render-oss/cli/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jtamagnan ];
+    mainProgram = "render";
+  };
+}
