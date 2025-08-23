From: "iamanaws" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] near-facsimile: init at 1.0.9
Date: Sat, 23 Aug 2025 17:09:55 +0000
Message-ID: <436244.patch.3fa8d065dadf@nixpkgs.nixlore.dev>
In-Reply-To: <436244@nixpkgs.nixlore.dev>
References: <436244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436244/commits/3fa8d065dadf4a291eebfa9fef9167e0babbb851
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/near-facsimile/package.nix | 30 ++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/ne/near-facsimile/package.nix

diff --git a/pkgs/by-name/ne/near-facsimile/package.nix b/pkgs/by-name/ne/near-facsimile/package.nix
new file mode 100644
index 000000000000..800c926f27e2
--- /dev/null
+++ b/pkgs/by-name/ne/near-facsimile/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "near-facsimile";
+  version = "1.0.9";
+
+  src = fetchFromGitHub {
+    owner = "msuchane";
+    repo = "near-facsimile";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JJoouEIccTEQtS8FliBEQr4zPcIqSt9PtAxAch5mOG0=";
+  };
+
+  cargoHash = "sha256-w6Diqvti8BJFk1OHIVP1cjez3KYFwShMqv1/f4oUnrI=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Find similar or identical text files in a directory";
+    homepage = "https://github.com/msuchane/near-facsimile";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ iamanaws ];
+    mainProgram = "near-facsimile";
+  };
+})
