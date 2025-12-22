From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] monadoLibs: init
Date: Mon, 22 Dec 2025 12:06:47 +0000
Message-ID: <473267.patch.69deb5f7c131@nixpkgs.nixlore.dev>
In-Reply-To: <473267@nixpkgs.nixlore.dev>
References: <473267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473267/commits/69deb5f7c13198cade4214353175503326b4744a
X-GitHub-Login: Red-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be useful to avoid having to create many overrides.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/mo/monadoLibs/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)
 create mode 100644 pkgs/by-name/mo/monadoLibs/package.nix

diff --git a/pkgs/by-name/mo/monadoLibs/package.nix b/pkgs/by-name/mo/monadoLibs/package.nix
new file mode 100644
index 000000000000..a3f21314fa66
--- /dev/null
+++ b/pkgs/by-name/mo/monadoLibs/package.nix
@@ -0,0 +1,8 @@
+{
+  monado,
+  ...
+}@args:
+monado.override {
+  clientLibOnly = true;
+}
+// removeAttrs args [ "monado" ]
