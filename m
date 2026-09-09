From: "Myzel394" <myzel394.xyllian@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quien: init at 0.12.0
Date: Wed, 09 Sep 2026 20:09:49 +0000
Message-ID: <561716.patch.688bb54cca92@nixpkgs.nixlore.dev>
In-Reply-To: <561716@nixpkgs.nixlore.dev>
References: <561716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561716/commits/688bb54cca92594f27fe2305c63a150e3e9fa201
X-GitHub-Login: Myzel394
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quien/package.nix | 54 +++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/qu/quien/package.nix

diff --git a/pkgs/by-name/qu/quien/package.nix b/pkgs/by-name/qu/quien/package.nix
new file mode 100644
index 000000000000..3ad43598cd81
--- /dev/null
+++ b/pkgs/by-name/qu/quien/package.nix
@@ -0,0 +1,54 @@
+{
+  buildGo126Module,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  stdenvNoCC,
+  installShellFiles,
+}:
+
+buildGo126Module (finalAttrs: {
+  pname = "quien";
+  version = "0.12.0";
+
+  src = fetchFromGitHub {
+    owner = "retlehs";
+    repo = "quien";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HTTogbcBa/dOIZAl1sNCqZODlFk50N+94jDxQrWQwb8=";
+  };
+
+  vendorHash = "sha256-7gP6eN+lF90kSltQMHkVTTanogEAtbLnENdZTF9f98c=";
+
+  subPackages = [ "." ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''
+    installShellCompletion --cmd quien \
+      --bash <($out/bin/quien completion bash) \
+      --fish <($out/bin/quien completion fish) \
+      --zsh <($out/bin/quien completion zsh)
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  meta = with lib; {
+    description = "A better WHOIS lookup tool";
+    homepage = "https://benword.com/quien-a-better-whois-lookup-tool";
+    changelog = "https://github.com/retlehs/quien/releases/tag/v${finalAttrs.version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ myzel394 ];
+    mainProgram = "quien";
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+})
