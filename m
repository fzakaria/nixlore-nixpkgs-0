From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prototool: drop
Date: Fri, 04 Sep 2026 08:05:31 +0000
Message-ID: <559788.patch.337cd2ec8de9@nixpkgs.nixlore.dev>
In-Reply-To: <559788@nixpkgs.nixlore.dev>
References: <559788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559788/commits/337cd2ec8de9d948c20c232423cc88c354889dca
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream archived it and recommends Buf: https://github.com/uber/prototool
---
 pkgs/by-name/pr/prototool/package.nix | 41 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 2 files changed, 1 insertion(+), 41 deletions(-)
 delete mode 100644 pkgs/by-name/pr/prototool/package.nix

diff --git a/pkgs/by-name/pr/prototool/package.nix b/pkgs/by-name/pr/prototool/package.nix
deleted file mode 100644
index 3f997616d91b..000000000000
--- a/pkgs/by-name/pr/prototool/package.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  makeWrapper,
-  protobuf,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "prototool";
-  version = "1.10.0";
-
-  src = fetchFromGitHub {
-    owner = "uber";
-    repo = "prototool";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-T6SjjyHC4j5du2P4Emcfq/ZFbuCpMPPJFJTHb/FNMAo=";
-  };
-
-  vendorHash = "sha256-W924cy6bd3V/ep3JmzUCV7iuYNukEetr90SKmLMH0j8=";
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  doCheck = false;
-
-  postInstall = ''
-    wrapProgram "$out/bin/prototool" \
-      --prefix PROTOTOOL_PROTOC_BIN_PATH : "${protobuf}/bin/protoc" \
-      --prefix PROTOTOOL_PROTOC_WKT_PATH : "${protobuf}/include"
-  '';
-
-  subPackages = [ "cmd/prototool" ];
-
-  meta = {
-    homepage = "https://github.com/uber/prototool";
-    description = "Your Swiss Army Knife for Protocol Buffers";
-    mainProgram = "prototool";
-    maintainers = [ ];
-    license = lib.licenses.mit;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 82cf65aa5c34..d95e74908f0a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2094,6 +2094,7 @@ mapAliases {
   protonvpn-cli = throw "protonvpn-cli source code was removed from upstream. Use proton-vpn-cli instead."; # Added 2025-10-16
   protonvpn-cli_2 = throw "protonvpn-cli_2 has been removed due to being deprecated. Use proton-vpn-cli instead."; # Added 2025-10-16
   protonvpn-gui = warnAlias "'protonvpn-gui' has been renamed to/replaced by 'proton-vpn'" proton-vpn; # Added 2026-02-23
+  prototool = throw "'prototool' has been removed. Use 'buf' instead."; # Added 2026-09-04
   proxmark3-rrg = throw "'proxmark3-rrg' has been renamed to/replaced by 'proxmark3'"; # Converted to throw 2025-10-27
   pscid = throw "'pscid' has been removed because it was unmaintained upstream"; # Added 2025-12-12
   psi = throw "'psi' has been removed as it depended on EOL qt5 webengine. Consider moving to psi-plus, a somewhat more maintained fork."; # Added 2026-04-15
