From: "xcl0716" <122443427+xcl0716@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bashka: init at 0.12.0
Date: Wed, 21 Oct 2026 07:34:30 +0000
Message-ID: <576722.patch.720da15018d4@nixpkgs.nixlore.dev>
In-Reply-To: <576722@nixpkgs.nixlore.dev>
References: <576722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576722/commits/720da15018d43c6e84d35904c328cc52adbdf862
X-GitHub-Login: xcl0716
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bashka/package.nix | 38 ++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ba/bashka/package.nix

diff --git a/pkgs/by-name/ba/bashka/package.nix b/pkgs/by-name/ba/bashka/package.nix
new file mode 100644
index 000000000000..fcc259dca5bf
--- /dev/null
+++ b/pkgs/by-name/ba/bashka/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  curl,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "bashka";
+  version = "0.12.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "dmtrKovalenko";
+    repo = "bashka";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-NFwLY7C7f41o+s2P0ko5sNtoYV5k6ZbrG79YqwSHqng=";
+  };
+
+  cargoHash = "sha256-HndILkETkZIhko03/kxhPRiqg58wRqRDPslFXEkrp1A=";
+
+  nativeCheckInputs = [ curl ];
+
+  # Flaky upstream test (fails outside of the Nix environment as well).
+  checkFlags = [
+    "--skip=piped_install_captures_origin_and_update_reruns_it"
+  ];
+
+  meta = {
+    description = "Static verification of bash installation scripts to guard against curl | bash risks";
+    changelog = "https://github.com/dmtrKovalenko/bashka/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/dmtrKovalenko/bashka";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.xcl0716 ];
+    platforms = lib.platforms.unix;
+    mainProgram = "bashka";
+  };
+})
