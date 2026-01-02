From: "Ephemeral" <theephemeral.txt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-enum: init at 0.9.2
Date: Fri, 02 Jan 2026 06:22:19 +0000
Message-ID: <476140.patch.b960356cff0a@nixpkgs.nixlore.dev>
In-Reply-To: <476140@nixpkgs.nixlore.dev>
References: <476140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476140/commits/b960356cff0a142b83de75a492e3fc0842882e56
X-GitHub-Login: Nadim147c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-enum/package.nix | 44 +++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/go/go-enum/package.nix

diff --git a/pkgs/by-name/go/go-enum/package.nix b/pkgs/by-name/go/go-enum/package.nix
new file mode 100644
index 000000000000..b62d9f8f3a86
--- /dev/null
+++ b/pkgs/by-name/go/go-enum/package.nix
@@ -0,0 +1,44 @@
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
+  version = "0.9.2";
+
+  src = fetchFromGitHub {
+    owner = "abice";
+    repo = "go-enum";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VZH7xLEDqU8N7oU3tOWVdTABEQEp2mlh1NtTg22hzco=";
+  };
+
+  vendorHash = "sha256-bqJ+KBUsJzTNqeshq3eXFImW/JYL7zmCEwcy2xQHJeE=";
+
+  __structuredAttrs = true;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=v${finalAttrs.version}"
+    "-X main.builtBy=nix"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Enum generator for go";
+    homepage = "https://github.com/abice/go-enum";
+    license = lib.licenses.mit;
+    mainProgram = "go-enum";
+    maintainers = with lib.maintainers; [ Nadim147c ];
+    platforms = lib.platforms.unix;
+  };
+})
