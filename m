From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fritz-tls: init at 0.29.0
Date: Sun, 27 Sep 2026 20:01:38 +0000
Message-ID: <567617.patch.121d29201ac9@nixpkgs.nixlore.dev>
In-Reply-To: <567617@nixpkgs.nixlore.dev>
References: <567617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567617/commits/121d29201ac999234912764165a7c3490db4c964
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/fritz-tls/package.nix | 45 +++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/fr/fritz-tls/package.nix

diff --git a/pkgs/by-name/fr/fritz-tls/package.nix b/pkgs/by-name/fr/fritz-tls/package.nix
new file mode 100644
index 000000000000..fdfc97a2a6c6
--- /dev/null
+++ b/pkgs/by-name/fr/fritz-tls/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildGo127Module,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGo127Module (finalAttrs: {
+  pname = "fritz-tls";
+  version = "0.29.0";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "tisba";
+    repo = "fritz-tls";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8N2AtNGnr7QMrtN6fuvhtuUAIERKqZ+ZM701zgtvudg=";
+  };
+
+  vendorHash = "sha256-WwX8o4Z4Jz3tixbl2YKQ0GiT4b1dGhV/JzMNDRD4oRM=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${finalAttrs.version}"
+    "-X=main.commit=${finalAttrs.src.rev}"
+    "-X=main.date=1970-01-01T00:00:00Z"
+  ];
+
+  env = {
+    CGO_ENABLED = "0";
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Automate TLS certificate installation for AVM FRITZ!Box";
+    homepage = "https://github.com/tisba/fritz-tls";
+    changelog = "https://github.com/tisba/fritz-tls/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ marie ];
+    mainProgram = "fritz-tls";
+  };
+})
