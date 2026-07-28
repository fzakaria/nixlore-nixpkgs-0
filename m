From: "Ephemeral" <theephemeral.txt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-enum: init at 0.9.4
Date: Tue, 28 Jul 2026 06:19:11 +0000
Message-ID: <546560.patch.943f2d41d8fb@nixpkgs.nixlore.dev>
In-Reply-To: <546560@nixpkgs.nixlore.dev>
References: <546560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546560/commits/943f2d41d8fb7e8a33f68c7e41b469211d4b9817
X-GitHub-Login: Nadim147c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-enum/package.nix | 47 +++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/go/go-enum/package.nix

diff --git a/pkgs/by-name/go/go-enum/package.nix b/pkgs/by-name/go/go-enum/package.nix
new file mode 100644
index 000000000000..85478039dc05
--- /dev/null
+++ b/pkgs/by-name/go/go-enum/package.nix
@@ -0,0 +1,47 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "go-enum";
+  version = "0.9.4";
+
+  src = fetchFromGitHub {
+    owner = "abice";
+    repo = "go-enum";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fFMTnbQ6RUGxvANHveB1YrXlppgUVTJIRB4v1sV3GH8=";
+  };
+
+  vendorHash = "sha256-hGfwb0GZCxc3EQWvxs7/fNVEVGGQE2I0B+MMaH7ecPM=";
+
+  __structuredAttrs = true;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  subPackages = [ "." ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=v${finalAttrs.version}"
+    "-X main.builtBy=nixpkgs"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Enum generator for go";
+    homepage = "https://github.com/abice/go-enum";
+    changelog = "https://github.com/abice/go-enum/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "go-enum";
+    maintainers = with lib.maintainers; [ Nadim147c ];
+    platforms = lib.platforms.unix;
+  };
+})
