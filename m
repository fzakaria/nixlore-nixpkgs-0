From: "Silvio Ankermann" <silvio@booq.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] koffan: init at 2.1.1
Date: Fri, 27 Feb 2026 18:23:28 +0000
Message-ID: <494898.patch.6c8472556e33@nixpkgs.nixlore.dev>
In-Reply-To: <494898@nixpkgs.nixlore.dev>
References: <494898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494898/commits/6c8472556e33b67454cb514aa678dee70f776d1c
X-GitHub-Login: Lykos153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/koffan/package.nix | 32 ++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ko/koffan/package.nix

diff --git a/pkgs/by-name/ko/koffan/package.nix b/pkgs/by-name/ko/koffan/package.nix
new file mode 100644
index 000000000000..29f935c1ccec
--- /dev/null
+++ b/pkgs/by-name/ko/koffan/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "koffan";
+  version = "2.1.1";
+
+  src = fetchFromGitHub {
+    owner = "PanSalut";
+    repo = "Koffan";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZFA/++iKJm7zrijDhNgvEK7rOUGfA2decG/BaK2Z8rk=";
+  };
+
+  vendorHash = "sha256-9QNqW1Cif5sNuI5rvM5JoBTdEwWWXROcmMOVP2eOc2M=";
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Free selfhosted groceries list for families and shared households";
+    mainProgram = "shopping-list";
+    homepage = "https://github.com/PanSalut/Koffan";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ lykos153 ];
+  };
+})
