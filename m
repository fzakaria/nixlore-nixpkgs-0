From: "Tomas Rivera" <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deja: init at 0.2.6
Date: Thu, 21 May 2026 16:50:10 +0000
Message-ID: <522718.patch.3a624316e316@nixpkgs.nixlore.dev>
In-Reply-To: <522718@nixpkgs.nixlore.dev>
References: <522718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522718/commits/3a624316e3161cd4550757880bc5ccc51393581d
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deja/package.nix | 41 ++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/de/deja/package.nix

diff --git a/pkgs/by-name/de/deja/package.nix b/pkgs/by-name/de/deja/package.nix
new file mode 100644
index 000000000000..74cfc1919719
--- /dev/null
+++ b/pkgs/by-name/de/deja/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+buildGoModule (finalAttrs: {
+  pname = "deja";
+  version = "0.2.5";
+  __structuredAttrs = true;
+  src = fetchFromGitHub {
+    owner = "Giammarco-Ferranti";
+    repo = "deja";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0eRXPtm+L1C4/fc/WLn9p2LV8uhJ4w+40hhA69+CEdw=";
+  };
+
+  vendorHash = "sha256-KmLdMK94cGOXMPJwWS6NgLB5OiNmJbszHdnLzauqJm8=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  doCheck = true;
+
+  nativeCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Predictive inline shell autosuggestions for zsh";
+    homepage = "https://github.com/Giammarco-Ferranti/deja";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ tomasrivera ];
+    mainProgram = "deja";
+  };
+})
