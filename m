From: "Joseph LaFreniere" <git@lafreniere.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frizbee: init at 0.1.10
Date: Sat, 21 Mar 2026 03:17:03 +0000
Message-ID: <501834.patch.b6932033eee0@nixpkgs.nixlore.dev>
In-Reply-To: <501834@nixpkgs.nixlore.dev>
References: <501834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501834/commits/b6932033eee087f5bddbf534746e273ba761b8a6
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frizbee/package.nix | 70 +++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/fr/frizbee/package.nix

diff --git a/pkgs/by-name/fr/frizbee/package.nix b/pkgs/by-name/fr/frizbee/package.nix
new file mode 100644
index 000000000000..a5cd4cdb7aa3
--- /dev/null
+++ b/pkgs/by-name/fr/frizbee/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "frizbee";
+  version = "0.1.10";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "stacklok";
+    repo = "frizbee";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DgUHGIld5T+eg9DemANE4exk0/JzMp7gBdbVtCi2nEc=";
+  };
+
+  vendorHash = "sha256-XJJ9375jJ0lN0VRO2c9QoG+1jkBmzKZG+T1DIHaLaq0=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  env.CGO_ENABLED = 0;
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd frizbee \
+      --bash <($out/bin/frizbee completion bash) \
+      --fish <($out/bin/frizbee completion fish) \
+      --zsh <($out/bin/frizbee completion zsh)
+
+    mkdir $out/share/powershell/ -p
+    $out/bin/frizbee completion pwsh > $out/share/powershell/frizbee.Completion.ps1
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${finalAttrs.version}"
+    "-X main.Commit=${finalAttrs.src.rev}"
+    # "-X main.CommitDate=1970-01-01" # epoch as placeholder
+    "-X main.TreeState=clean"
+    "-X github.com/stacklok/frizbee/internal/cli.CLIVersion=${finalAttrs.version}"
+  ];
+
+  # Skip tests that require network access.
+  checkFlags = [
+    "-skip"
+    (lib.concatStringsSep "|" [
+      "TestReplacer_ParseGitHubActionString"
+      "TestReplacer_ParseGitHubActionsInFile"
+      "TestGetChecksum"
+    ])
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Throw a tag at it and it comes back with a checksum";
+    homepage = "https://github.com/stacklok/frizbee";
+    changelog = "https://github.com/stacklok/frizbee/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ lafrenierejm ];
+    mainProgram = "frizbee";
+  };
+})
