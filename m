From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wg-access-server: drop
Date: Sat, 14 Nov 2026 19:47:12 +0000
Message-ID: <588317.patch.75494e239a2d@nixpkgs.nixlore.dev>
In-Reply-To: <588317@nixpkgs.nixlore.dev>
References: <588317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588317/commits/75494e239a2d7b73bcb2e5d6cd5788d34711af18
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wg/wg-access-server/package.nix | 78 --------------------
 pkgs/top-level/aliases.nix                   |  1 +
 2 files changed, 1 insertion(+), 78 deletions(-)
 delete mode 100644 pkgs/by-name/wg/wg-access-server/package.nix

diff --git a/pkgs/by-name/wg/wg-access-server/package.nix b/pkgs/by-name/wg/wg-access-server/package.nix
deleted file mode 100644
index 387e84735ec3..000000000000
--- a/pkgs/by-name/wg/wg-access-server/package.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  buildNpmPackage,
-  fetchFromGitHub,
-  makeWrapper,
-  iptables,
-  nixosTests,
-  nodejs_22,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "wg-access-server";
-  version = "0.13.1";
-
-  src = fetchFromGitHub {
-    owner = "freifunkMUC";
-    repo = "wg-access-server";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-x4QNEn5SR6D1YIiv+mKnQlZ94jZ7BrdIxiLxBqhtBjg=";
-  };
-
-  proxyVendor = true; # darwin/linux hash mismatch
-  vendorHash = "sha256-pjQeF1+1gr/0pF76KNdK7GDX3pYBTqqY3xbJeMLsJIM=";
-
-  env.CGO_ENABLED = 1;
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  checkFlags = [ "-skip=TestDNSProxy_ServeDNS" ];
-
-  ui = buildNpmPackage {
-    inherit (finalAttrs) version src;
-    pname = "wg-access-server-ui";
-
-    nodejs = nodejs_22;
-
-    npmDepsHash = "sha256-UntV5+9E2lyp8IQGKbbnBNdd0JLvM5NsfkLvCSOgyGo=";
-
-    sourceRoot = "${finalAttrs.src.name}/website";
-
-    installPhase = ''
-      mv build $out
-    '';
-  };
-
-  postPatch = ''
-    substituteInPlace internal/services/website_router.go \
-        --replace-fail 'website/build' "${finalAttrs.ui}"
-  '';
-
-  preBuild = ''
-    VERSION=v${finalAttrs.version} go generate buildinfo/buildinfo.go
-  '';
-
-  postInstall = ''
-    mkdir -p $out/
-    wrapProgram  $out/bin/wg-access-server \
-      --prefix PATH : ${lib.makeBinPath [ iptables ]}
-  '';
-
-  passthru = {
-    tests = { inherit (nixosTests) wg-access-server; };
-  };
-
-  meta = {
-    description = "All-in-one WireGuard VPN solution with a web ui for connecting devices";
-    homepage = "https://github.com/freifunkMUC/wg-access-server";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ xanderio ];
-    mainProgram = "wg-access-server";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1069d3d780e7..42f0bd0ffdf8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2902,6 +2902,7 @@ mapAliases {
   webkitgtk_4_0 = throw "'webkitgtk_4_0' has been removed, port to `libsoup_3` and switch to `webkitgtk_4_1`"; # Added 2025-10-08
   webmacs = throw "webmacs has been removed as it was unmaintained upstream"; # Added 2026-02-03
   welkin = throw "welkin was removed as it is unmaintained upstream"; # Added 2026-01-01
+  wg-access-server = throw "'wg-access-server' was removed as it was unmaintained within nixpkgs"; # Added 2026-11-14
   whalebird = throw "'whalebird' has been removed because it was using an EOL electron version"; # Added 2026-03-20
   whatsapp-for-linux = throw "'whatsapp-for-linux' has been removed because it was unmaintained and archived upstream. Consider using 'karere' instead"; # Converted to throw 2025-10-27
   whisper = throw "'whisper' was removed as it is unmaintained upstream and vendored insecure outdated libraries"; # Added 2026-05-01
