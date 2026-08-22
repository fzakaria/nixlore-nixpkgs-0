From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chroncal: init at 0.7.12
Date: Sat, 22 Aug 2026 10:10:25 +0000
Message-ID: <555349.patch.3ae1af9506ba@nixpkgs.nixlore.dev>
In-Reply-To: <555349@nixpkgs.nixlore.dev>
References: <555349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555349/commits/3ae1af9506ba9d612a75a1c5f3981516a7277978
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chroncal/package.nix | 49 ++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/ch/chroncal/package.nix

diff --git a/pkgs/by-name/ch/chroncal/package.nix b/pkgs/by-name/ch/chroncal/package.nix
new file mode 100644
index 000000000000..0c0faf57a21d
--- /dev/null
+++ b/pkgs/by-name/ch/chroncal/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+  stdenv,
+}:
+buildGoModule (finalAttrs: {
+  pname = "chroncal";
+  version = "0.7.12";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "DouglasdeMoura";
+    repo = "chroncal";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-N3VHM5b06UNKBMGEi3txlm/XY+sq3ic+nCEAzugz+zs=";
+  };
+
+  vendorHash = "sha256-kkorYX/WY/IHCAZExfkUVBxb8wl9kae8CWd+WVD9Q8k=";
+
+  nativeBuildInputs = [
+    writableTmpDirAsHomeHook # multiple tests need a writable $HOME for the database
+  ];
+
+  ldflags = [
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  doCheck = stdenv.hostPlatform.isLinux; # some tests need local networking and some doesn't use correctly writableTmpDirAsHomeHook
+
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal-first calendar, todo, and journal manager with iCalendar support and CalDAV sync";
+    homepage = "https://github.com/DouglasdeMoura/chroncal";
+    changelog = "https://github.com/DouglasdeMoura/chroncal/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ tomasrivera ];
+    mainProgram = "chroncal";
+  };
+})
