From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] otp-migration-tool: init at 0.1.0
Date: Fri, 20 Nov 2026 09:47:15 +0000
Message-ID: <590784.patch.14b9d0d27fed@nixpkgs.nixlore.dev>
In-Reply-To: <590784@nixpkgs.nixlore.dev>
References: <590784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590784/commits/14b9d0d27fed4573816011cd498a06d516defed4
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ot/otp-migration-tool/package.nix | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ot/otp-migration-tool/package.nix

diff --git a/pkgs/by-name/ot/otp-migration-tool/package.nix b/pkgs/by-name/ot/otp-migration-tool/package.nix
new file mode 100644
index 000000000000..142191ceccfe
--- /dev/null
+++ b/pkgs/by-name/ot/otp-migration-tool/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "otp-migration-tool";
+  version = "0.1.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mshegolev";
+    repo = "otp-migration-tool";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-J79wCmmI8oV4svQ2zH9Bho0jCTniAfCKw7cr5Td/Vsk=";
+  };
+
+  vendorHash = "sha256-we6goW4PVTN0jdlsK942I9Q1aP1gft9DX72G4Tdkgs8=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${finalAttrs.version}"
+    "-X=main.commit=${finalAttrs.src.rev}"
+    "-X=main.date=1970-01-01T00:00:00Z"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Decode Google Authenticator migration QR codes (otpauth-migration://) into otpauth:// URIs, base32 secrets, and TOTP codes. Pure-Go, single static binary, no system deps";
+    homepage = "https://github.com/mshegolev/otp-migration-tool";
+    changelog = "https://github.com/mshegolev/otp-migration-tool/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "otp-migrate";
+  };
+})
