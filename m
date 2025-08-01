From: "Jack Williams" <1736957+jpwilliams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] inngest: init at 1.11.2
Date: Fri, 01 Aug 2025 11:56:34 +0000
Message-ID: <430097.patch.3d90c7599709@nixpkgs.nixlore.dev>
In-Reply-To: <430097@nixpkgs.nixlore.dev>
References: <430097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430097/commits/3d90c7599709df7f9b1f42cf8df6ea7f8950b00a
X-GitHub-Login: jpwilliams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inngest/package.nix | 46 +++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/in/inngest/package.nix

diff --git a/pkgs/by-name/in/inngest/package.nix b/pkgs/by-name/in/inngest/package.nix
new file mode 100644
index 000000000000..6183c1d403df
--- /dev/null
+++ b/pkgs/by-name/in/inngest/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "inngest";
+  version = "1.11.2";
+
+  src = fetchFromGitHub {
+    owner = "inngest";
+    repo = "inngest";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5biiAozUwQlZn5VPHvon1aEOL1pc9MGFfhyCqUtvQFw=";
+  };
+
+  vendorHash = null;
+
+  subPackages = [ "cmd" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/inngest/inngest/pkg/inngest/version.Version=${finalAttrs.version}"
+  ];
+
+  # Match goreleaser env: CGO_ENABLED=0
+  env.CGO_ENABLED = 0;
+
+  # Rename binary to match goreleaser config: binary: inngest
+  postInstall = ''
+    mv $out/bin/cmd $out/bin/inngest
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "The developer platform for easily building reliable workflows";
+    homepage = "https://www.inngest.com/";
+    license = lib.licenses.sspl;
+    maintainers = with lib.maintainers; [ jpwilliams ];
+    mainProgram = "inngest";
+  };
+})
