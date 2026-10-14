From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/56] fluxer-static: init at 2026.929.230311
Date: Wed, 14 Oct 2026 17:10:36 +0000
Message-ID: <574069.patch.411b7424c62e@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/411b7424c62e38144be37aaf525f4e2881dbf9f3
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/fluxer/default.nix |  1 +
 pkgs/servers/web-apps/fluxer/static.nix  | 29 ++++++++++++++++++++++++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/servers/web-apps/fluxer/static.nix

diff --git a/pkgs/servers/web-apps/fluxer/default.nix b/pkgs/servers/web-apps/fluxer/default.nix
index 6cfec41696fb..d781c7a4cb67 100644
--- a/pkgs/servers/web-apps/fluxer/default.nix
+++ b/pkgs/servers/web-apps/fluxer/default.nix
@@ -6,4 +6,5 @@
   gateway = callPackage ./gateway.nix { };
   media-proxy = callPackage ./media-proxy.nix { };
   push = callPackage ./push.nix { };
+  static = callPackage ./static.nix { };
 }
diff --git a/pkgs/servers/web-apps/fluxer/static.nix b/pkgs/servers/web-apps/fluxer/static.nix
new file mode 100644
index 000000000000..17a43624ff60
--- /dev/null
+++ b/pkgs/servers/web-apps/fluxer/static.nix
@@ -0,0 +1,29 @@
+{
+  fetchFromGitHub,
+  stdenv,
+  lib,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fluxer-static";
+  version = "2026.929.230311";
+
+  src = fetchFromGitHub {
+    owner = "fluxerapp";
+    repo = "fluxer";
+    tag = "${finalAttrs.pname}@${finalAttrs.version}";
+    hash = "sha256-3RNQ0hjTiYuiXnR9281R52a7sUzKwQD5Y52nEFD7gI8=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/share/fluxer-static
+
+    cp -r fluxer_static/{avatars,badges,desktop,embeds,emoji,web} $out/share/fluxer-static
+  '';
+
+  meta = {
+    description = "Static asset bundle for Fluxer, a free and open source instant messaging and VoIP chat app";
+    license = lib.licenses.agpl3Only;
+    homepage = "https://github.com/fluxerapp/fluxer";
+    maintainers = [ lib.maintainers.strangeglyph ];
+  };
+})
