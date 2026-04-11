From: "nemeott" <123220311+nemeott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models: init at 0.11.4
Date: Sat, 11 Apr 2026 06:32:08 +0000
Message-ID: <508854.patch.7d0d6da46bab@nixpkgs.nixlore.dev>
In-Reply-To: <508854@nixpkgs.nixlore.dev>
References: <508854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508854/commits/7d0d6da46baba621eae16cea0e64aa6596461d6a
X-GitHub-Login: nemeott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models/package.nix | 32 ++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/mo/models/package.nix

diff --git a/pkgs/by-name/mo/models/package.nix b/pkgs/by-name/mo/models/package.nix
new file mode 100644
index 000000000000..22ba6054d651
--- /dev/null
+++ b/pkgs/by-name/mo/models/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "models";
+  version = "0.11.4";
+
+  src = fetchFromGitHub {
+    owner = "arimxyer";
+    repo = "models";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AsSuxRXJvYtJkVISYyZ7lPz/ouMyDFBv3EGVi12WJ74=";
+  };
+
+  cargoHash = "sha256-qAomuqDkcj/t4LVaRGIeX1+j6MEgv1rSH3JtCTHm2As=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "TUI and CLI for browsing AI models, benchmarks, coding agents, and statuses for AI providers";
+    homepage = "https://github.com/arimxyer/models";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nemeott ];
+    mainProgram = "models";
+  };
+})
