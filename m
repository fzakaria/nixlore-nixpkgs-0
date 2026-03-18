From: "Artur Sannikov" <git-sign@asannikov.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] subtui: init at 2.12.2
Date: Wed, 18 Mar 2026 19:18:23 +0000
Message-ID: <501111.patch.a139ee4bac40@nixpkgs.nixlore.dev>
In-Reply-To: <501111@nixpkgs.nixlore.dev>
References: <501111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501111/commits/a139ee4bac409ddd246943434665879a0c293578
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/subtui/package.nix | 39 ++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/su/subtui/package.nix

diff --git a/pkgs/by-name/su/subtui/package.nix b/pkgs/by-name/su/subtui/package.nix
new file mode 100644
index 000000000000..620f3172c609
--- /dev/null
+++ b/pkgs/by-name/su/subtui/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  mpv,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule (finalAttrs: {
+  pname = "subtui";
+  version = "2.11.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "MattiaPun";
+    repo = "subtui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-b8p1JBA5cdbDAD8BXJnvptWpuC6oQ+aZZVt6nnKUPFM=";
+  };
+
+  vendorHash = "sha256-LSEp0NaNsdnpDZTDUvpK5L7yPlqt3/W4jI9OOnvo7Lc=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=v${finalAttrs.version}"
+    "-X main.commit=${finalAttrs.src.rev}"
+  ];
+
+  buildInputs = [ mpv ];
+
+  meta = {
+    description = "Lightweight Subsonic TUI music player built in Go with scrobbling support";
+    homepage = "https://github.com/MattiaPun/SubTUI";
+    license = lib.licenses.mit;
+    changelog = "https://github.com/MattiaPun/SubTUI/releases/tag/v${finalAttrs.version}";
+    mainProgram = "SubTUI";
+    maintainers = with lib.maintainers; [ artur-sannikov ];
+  };
+})
