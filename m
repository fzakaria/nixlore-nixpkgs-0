From: "Ilya Epifanov" <mail@ilya.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] huggingface-cli: init at 1.16.0
Date: Wed, 10 Jun 2026 17:19:40 +0000
Message-ID: <530434.patch.e5828ea0b41b@nixpkgs.nixlore.dev>
In-Reply-To: <530434@nixpkgs.nixlore.dev>
References: <530434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530434/commits/e5828ea0b41bfed91efba6acd1b75bf383db8d13
X-GitHub-Login: ilya-epifanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/huggingface-cli/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)
 create mode 100644 pkgs/by-name/hu/huggingface-cli/package.nix

diff --git a/pkgs/by-name/hu/huggingface-cli/package.nix b/pkgs/by-name/hu/huggingface-cli/package.nix
new file mode 100644
index 000000000000..679abfa93132
--- /dev/null
+++ b/pkgs/by-name/hu/huggingface-cli/package.nix
@@ -0,0 +1,8 @@
+{ python3Packages }:
+
+let
+  inherit (python3Packages) toPythonApplication huggingface-hub;
+in
+(toPythonApplication huggingface-hub).overrideAttrs {
+  __structuredAttrs = true;
+}
