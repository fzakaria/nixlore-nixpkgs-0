From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tpm-trust: init at 0.4.1
Date: Mon, 27 Apr 2026 13:10:28 +0000
Message-ID: <514020.patch.4ef36d717379@nixpkgs.nixlore.dev>
In-Reply-To: <514020@nixpkgs.nixlore.dev>
References: <514020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514020/commits/4ef36d71737946a9d1ae27ff225497e0805c8687
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tpm-trust is a tool which can be used
to check verify if a TPM from the major
vendors present a valid endorsement certificate.

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/by-name/tp/tpm-trust/package.nix | 48 +++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/tp/tpm-trust/package.nix

diff --git a/pkgs/by-name/tp/tpm-trust/package.nix b/pkgs/by-name/tp/tpm-trust/package.nix
new file mode 100644
index 000000000000..eec81092994c
--- /dev/null
+++ b/pkgs/by-name/tp/tpm-trust/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  buildGo125Module,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+
+buildGo125Module (finalAttrs: {
+  pname = "tpm-trust";
+  version = "0.4.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "loicsikidi";
+    repo = "tpm-trust";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hhcIO+Od5Hhzm9evRlBHIicj+rivFn1H647mCKMq048=";
+  };
+
+  vendorHash = "sha256-MKUZ87Ketw29cyCa/7fVcQmlsJa8shwz4gHT3mhRaco=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+    "-X main.builtBy=nix"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd tpm-trust \
+      --bash <($out/bin/tpm-trust completion bash) \
+      --zsh <($out/bin/tpm-trust completion zsh) \
+      --fish <($out/bin/tpm-trust completion fish)
+  '';
+
+  meta = {
+    description = "Validate TPM authenticity by checking its Endorsement Key certificate against manufacturer root certificates";
+    homepage = "https://github.com/loicsikidi/tpm-trust";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ thillux ];
+    mainProgram = "tpm-trust";
+    platforms = lib.platforms.linux;
+  };
+})
