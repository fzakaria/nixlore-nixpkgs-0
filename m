From: "keepinfov" <218463407+keepinfov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] 2cha: init at 0.6.2
Date: Mon, 08 Dec 2025 17:17:21 +0000
Message-ID: <469043.patch.2facb1a7aabb@nixpkgs.nixlore.dev>
In-Reply-To: <469043@nixpkgs.nixlore.dev>
References: <469043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469043/commits/2facb1a7aabb4e0a1d83337ced88aa773263f06e
X-GitHub-Login: keepinfov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_2/_2cha/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/_2/_2cha/package.nix

diff --git a/pkgs/by-name/_2/_2cha/package.nix b/pkgs/by-name/_2/_2cha/package.nix
new file mode 100644
index 000000000000..cb7ec0655591
--- /dev/null
+++ b/pkgs/by-name/_2/_2cha/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "2cha";
+  version = "0.6.2";
+
+  src = fetchFromGitHub {
+    owner = "keepinfov";
+    repo = "2cha";
+    tag = "v${version}";
+    sha256 = "sha256-NFV4VPn2b4fHHRtAOvNIcOnWaSf4J99prfdf38R2iSg=";
+  };
+
+  cargoHash = "sha256-84GRkTnGPXrYAbZq35I+C7isQ3dnXSv7meJf1Rvgrak=";
+
+  meta = {
+    description = "Minimalist VPN tool powered by ChaCha20-Poly1305 encryption";
+    homepage = "https://github.com/keepinfov/2cha";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ keepinfov ];
+    mainProgram = "2cha";
+    platforms = lib.platforms.unix;
+  };
+}
