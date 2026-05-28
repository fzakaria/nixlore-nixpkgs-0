From: "Matthias J. Kannwischer" <matthias@zerorisc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] slothy: init at 0.2.0
Date: Thu, 28 May 2026 10:14:53 +0000
Message-ID: <525159.patch.d3c64ecbb5d6@nixpkgs.nixlore.dev>
In-Reply-To: <525159@nixpkgs.nixlore.dev>
References: <525159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525159/commits/d3c64ecbb5d6b458f3ddc0866146655e469ccea4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ecf8d2a7499e007122ad5d65c952c23a13bee2a9)
---
 pkgs/by-name/sl/slothy/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)
 create mode 100644 pkgs/by-name/sl/slothy/package.nix

diff --git a/pkgs/by-name/sl/slothy/package.nix b/pkgs/by-name/sl/slothy/package.nix
new file mode 100644
index 000000000000..a07c0bb41594
--- /dev/null
+++ b/pkgs/by-name/sl/slothy/package.nix
@@ -0,0 +1,8 @@
+{ python3Packages }:
+
+(python3Packages.toPythonApplication python3Packages.slothy).overrideAttrs (old: {
+  __structuredAttrs = true;
+  meta = old.meta // {
+    mainProgram = "slothy-cli";
+  };
+})
