From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ferret: init at 0.18.1
Date: Sat, 23 Aug 2025 16:12:27 +0000
Message-ID: <436231.patch.763cfd61a9f1@nixpkgs.nixlore.dev>
In-Reply-To: <436231@nixpkgs.nixlore.dev>
References: <436231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436231/commits/763cfd61a9f1a17ee1ef964704cc9ecd942e81a1
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/ferret/package.nix | 44 ++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/fe/ferret/package.nix

diff --git a/pkgs/by-name/fe/ferret/package.nix b/pkgs/by-name/fe/ferret/package.nix
new file mode 100644
index 000000000000..6d381941ef94
--- /dev/null
+++ b/pkgs/by-name/fe/ferret/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "ferret";
+  version = "0.18.1";
+
+  vendorHash = "sha256-F8NpMcIQUOlhjGB/Fc7mVW9HNn5O0AC26Onu9pGixz4=";
+
+  src = fetchFromGitHub {
+    owner = "MontFerret";
+    repo = "ferret";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-LqXP4h9V4rPgzPt6UQ3XZ0/RFFuGvSdTu3UIDeXKcT4=";
+  };
+
+  checkFlags = [
+    # Uses an HTTP request to validate that a URL returns a response.
+    # No networking in build sandbox.
+    # https://github.com/MontFerret/ferret/blob/v0.18.1/pkg/stdlib/html/document_exists.go#L17-L74
+    "-skip=TestDocumentExists"
+  ];
+
+  env.CGO_ENABLED = 0;
+
+  postInstall = ''
+    mv $out/bin/e2e $out/bin/ferret
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Declarative web scraping system aiming to simplify data extraction from the web";
+    homepage = "https://www.montferret.dev/";
+    downloadPage = "https://github.com/MontFerret/ferret/releases/v${finalAttrs.version}";
+    changelog = "https://github.com/MontFerret/ferret/blob/v${finalAttrs.version}/CHANGELOG.md";
+    maintainers = with lib.maintainers; [ kpbaks ];
+    license = lib.licenses.asl20;
+    mainProgram = "ferret";
+  };
+})
