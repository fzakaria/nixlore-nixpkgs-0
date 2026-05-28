From: "Harsh Chokshi" <hchokshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-lovelace-modules.trash-card: init at 2.4.7
Date: Thu, 28 May 2026 07:03:00 +0000
Message-ID: <525127.patch.3f1fb205c274@nixpkgs.nixlore.dev>
In-Reply-To: <525127@nixpkgs.nixlore.dev>
References: <525127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525127/commits/3f1fb205c27473bd8101f945f758cb293f59df92
X-GitHub-Login: hchokshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../trash-card/package.nix                    | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/trash-card/package.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/trash-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/trash-card/package.nix
new file mode 100644
index 000000000000..65fda2f903c5
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/trash-card/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "trash-card";
+  version = "2.4.7";
+
+  src = fetchFromGitHub {
+    owner = "idaho";
+    repo = "hassio-trash-card";
+    tag = finalAttrs.version;
+    hash = "sha256-Zf+iUcJs45eguaDJcuto6ccc/puormFajmYMc7Qpdsw=";
+  };
+
+  npmDepsHash = "sha256-zvsJASztDfecn+FRvQPmT0vIblaCD11eBM9LLq+VFrg=";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp dist/trashcard.js $out/
+
+    runHook postInstall
+  '';
+
+  passthru.entrypoint = "trashcard.js";
+
+  meta = {
+    description = "Custom Home Assistant card that displays your current and upcoming trash collection schedule.";
+    homepage = "https://github.com/idaho/hassio-trash-card";
+    changelog = "https://github.com/idaho/hassio-trash-card/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.hchokshi ];
+  };
+})
