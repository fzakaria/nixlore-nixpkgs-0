From: "Haseeb Majid" <hello@haseebmajid.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-enum: init at 0.9.1
Date: Sun, 21 Sep 2025 11:19:30 +0000
Message-ID: <444938.patch.44a20050c310@nixpkgs.nixlore.dev>
In-Reply-To: <444938@nixpkgs.nixlore.dev>
References: <444938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444938/commits/44a20050c31027addd1d059bfb7672c15526369f
X-GitHub-Login: hmajid2301
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Justin Restivo <justin.p.restivo@gmail.com>

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/go/go-enum/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/go/go-enum/package.nix

diff --git a/pkgs/by-name/go/go-enum/package.nix b/pkgs/by-name/go/go-enum/package.nix
new file mode 100644
index 000000000000..0730fbabac07
--- /dev/null
+++ b/pkgs/by-name/go/go-enum/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "go-enum";
+  version = "0.9.1";
+
+  src = fetchFromGitHub {
+    owner = "abice";
+    repo = "go-enum";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-1eAMCr7GeXwzHS1E9Udp0l2eMOiihhm7aAOQEyKNQa8=";
+  };
+
+  vendorHash = "sha256-AlJzwJtQaJNqulw9alltwSw8gVEBx58cejlkgXYuOAI=";
+
+  meta = {
+    description = "Eum generator for go";
+    homepage = "https://github.com/abice/go-enum";
+    changelog = "https://github.com/abice/go-enum/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hmajid2301 ];
+    mainProgram = "go-enum";
+  };
+})
