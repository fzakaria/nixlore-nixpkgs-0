From: "Arik Grahl" <mail@arik-grahl.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkdns-vanity: init at 1.1.0
Date: Wed, 17 Dec 2025 10:12:38 +0000
Message-ID: <471617.patch.3aab76557c5c@nixpkgs.nixlore.dev>
In-Reply-To: <471617@nixpkgs.nixlore.dev>
References: <471617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471617/commits/3aab76557c5c0b1cf403b5ef2c05f746a8ea127b
X-GitHub-Login: arikgrahl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pk/pkdns-vanity/package.nix | 33 ++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/pk/pkdns-vanity/package.nix

diff --git a/pkgs/by-name/pk/pkdns-vanity/package.nix b/pkgs/by-name/pk/pkdns-vanity/package.nix
new file mode 100644
index 000000000000..4800aba9c206
--- /dev/null
+++ b/pkgs/by-name/pk/pkdns-vanity/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  __structuredAttrs = true;
+  pname = "pkdns-vanity";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "jphastings";
+    repo = "pkdns-vanity";
+    tag = finalAttrs.version;
+    hash = "sha256-/P59HefwchprftyYEsLSAWFRCNN7VT8Y9DqBTwXpy4Y=";
+  };
+
+  vendorHash = "sha256-hocnLCzWN8srQcO3BMNkd2lt0m54Qe7sqAhUxVZlz1k=";
+
+  ldflags = [
+    "-s"
+  ];
+
+  meta = {
+    description = "Generator for vanity PKDNS domain names";
+    homepage = "https://github.com/jphastings/pkdns-vanity";
+    changelog = "https://github.com/jphastings/pkdns-vanity/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ arikgrahl ];
+    mainProgram = "pkdns-vanity";
+  };
+})
