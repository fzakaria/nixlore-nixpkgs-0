From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gonzo: init at 0.2.1
Date: Thu, 04 Sep 2025 19:04:21 +0000
Message-ID: <440232.patch.a7d95643693b@nixpkgs.nixlore.dev>
In-Reply-To: <440232@nixpkgs.nixlore.dev>
References: <440232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440232/commits/a7d95643693b71373a3c82a81b85a6d9360f441f
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gonzo/package.nix | 47 +++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/go/gonzo/package.nix

diff --git a/pkgs/by-name/go/gonzo/package.nix b/pkgs/by-name/go/gonzo/package.nix
new file mode 100644
index 000000000000..c6b6b6ba69c4
--- /dev/null
+++ b/pkgs/by-name/go/gonzo/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  go,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gonzo";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "control-theory";
+    repo = "gonzo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-P8Ntt8Dj5zq+Ff5MkZEvWabk2w5Cm6tXxl3ssMxDNok=";
+  };
+
+  vendorHash = "sha256-XKwtq8EF774lHLHtyFzveFa5agJa15CvhsuwwaQdJwU=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${finalAttrs.version}"
+    "-X=main.commit=${finalAttrs.src.tag}"
+    "-X=main.buildTime=1970-01-01T00:00:00Z"
+    "-X=main.goVersion=${lib.getVersion go}"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  meta = {
+    description = "TUI log analysis tool";
+    homepage = "https://gonzo.controltheory.com/";
+    downloadPage = "https://github.com/control-theory/gonzo";
+    changelog = "https://github.com/control-theory/gonzo/releases/tag/v${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "gonzo";
+  };
+})
