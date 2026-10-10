From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] monadoLib: init
Date: Sat, 10 Oct 2026 16:45:44 +0000
Message-ID: <572545.patch.a2d581fdd17c@nixpkgs.nixlore.dev>
In-Reply-To: <572545@nixpkgs.nixlore.dev>
References: <572545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572545/commits/a2d581fdd17c33496927681420e4ad5879bb5c05
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be useful to avoid having to create many overrides.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/mo/monadoLib/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)
 create mode 100644 pkgs/by-name/mo/monadoLib/package.nix

diff --git a/pkgs/by-name/mo/monadoLib/package.nix b/pkgs/by-name/mo/monadoLib/package.nix
new file mode 100644
index 000000000000..a3f21314fa66
--- /dev/null
+++ b/pkgs/by-name/mo/monadoLib/package.nix
@@ -0,0 +1,8 @@
+{
+  monado,
+  ...
+}@args:
+monado.override {
+  clientLibOnly = true;
+}
+// removeAttrs args [ "monado" ]
