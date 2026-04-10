From: "Imran Hossain" <hi@imranh.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kubesess: init at 3.0.0
Date: Fri, 10 Apr 2026 22:59:50 +0000
Message-ID: <508779.patch.a79535b5eb96@nixpkgs.nixlore.dev>
In-Reply-To: <508779@nixpkgs.nixlore.dev>
References: <508779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508779/commits/a79535b5eb960acdac4a9d610346296e7e3c994a
X-GitHub-Login: i077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubesess/package.nix | 36 ++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ku/kubesess/package.nix

diff --git a/pkgs/by-name/ku/kubesess/package.nix b/pkgs/by-name/ku/kubesess/package.nix
new file mode 100644
index 000000000000..34b7b1ba8779
--- /dev/null
+++ b/pkgs/by-name/ku/kubesess/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  kubectl,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "kubesess";
+  version = "3.0.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Ramilito";
+    repo = "kubesess";
+    tag = finalAttrs.version;
+    hash = "sha256-lb1fUPJjns8SXfvausGY9CChjsR6NpRSYkcOutbOt8c=";
+  };
+
+  # set_default_context & set_default_namespace tests call kubectl
+  nativeBuildInputs = [ kubectl ];
+
+  cargoHash = "sha256-DV/dniWxSbOxad+ovtHtz9l+icT93isLewqHu6MHoiQ=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Kubectl plugin managing sessions";
+    homepage = "https://github.com/Ramilito/kubesess";
+    changelog = "https://github.com/Ramilito/kubesess/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ i077 ];
+    mainProgram = "kubesess";
+  };
+})
