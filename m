From: "Matthias J. Kannwischer" <matthias@zerorisc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] slothy: init at 0.2.0
Date: Mon, 11 May 2026 09:26:12 +0000
Message-ID: <518986.patch.ecf8d2a7499e@nixpkgs.nixlore.dev>
In-Reply-To: <518986@nixpkgs.nixlore.dev>
References: <518986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518986/commits/ecf8d2a7499e007122ad5d65c952c23a13bee2a9
X-GitHub-Login: mkannwischer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
