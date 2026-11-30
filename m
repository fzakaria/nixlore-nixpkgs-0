From: "brokenpip3" <brokenpip3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] youtrack-cli: init at 1.0.0
Date: Mon, 30 Nov 2026 19:21:14 +0000
Message-ID: <595744.patch.7d73210a5991@nixpkgs.nixlore.dev>
In-Reply-To: <595744@nixpkgs.nixlore.dev>
References: <595744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595744/commits/7d73210a59916b704962e7460e2e1b3a2eb6fe21
X-GitHub-Login: brokenpip3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/youtrack-cli/package.nix | 52 ++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/yo/youtrack-cli/package.nix

diff --git a/pkgs/by-name/yo/youtrack-cli/package.nix b/pkgs/by-name/yo/youtrack-cli/package.nix
new file mode 100644
index 000000000000..59f745a5c601
--- /dev/null
+++ b/pkgs/by-name/yo/youtrack-cli/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "youtrack-cli";
+  version = "1.0.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "JetBrains";
+    repo = "youtrack-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-b4dcorFZLR2WwpgINlEs0PCZIGcdv8UvsJcRZux815c=";
+  };
+
+  vendorHash = "sha256-Kjoq3AdBQE2rPvpljlcQPE1z5N8OqYqZkrajsWGPHKg=";
+
+  subPackages = [ "." ];
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/JetBrains/youtrack-cli/internal.Version=${finalAttrs.version}"
+  ];
+
+  postInstall = ''
+    mv "$out/bin/youtrack-cli" "$out/bin/youtrack"
+    wrapProgram "$out/bin/youtrack" --set-default YOUTRACK_NO_UPDATE 1
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Official cli for youtrack (jetbrains)";
+    homepage = "https://github.com/JetBrains/youtrack-cli";
+    changelog = "https://github.com/JetBrains/youtrack-cli/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.brokenpip3 ];
+    mainProgram = "youtrack";
+  };
+})
