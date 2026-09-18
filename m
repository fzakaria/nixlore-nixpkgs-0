From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnslink-std-go: drop
Date: Fri, 18 Sep 2026 13:43:10 +0000
Message-ID: <564594.patch.26e96452db31@nixpkgs.nixlore.dev>
In-Reply-To: <564594@nixpkgs.nixlore.dev>
References: <564594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564594/commits/26e96452db3179839acbe496174e910e549393bb
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnslink-std-go/package.nix | 25 ----------------------
 pkgs/top-level/aliases.nix                 |  1 +
 2 files changed, 1 insertion(+), 25 deletions(-)
 delete mode 100644 pkgs/by-name/dn/dnslink-std-go/package.nix

diff --git a/pkgs/by-name/dn/dnslink-std-go/package.nix b/pkgs/by-name/dn/dnslink-std-go/package.nix
deleted file mode 100644
index a94aa8567519..000000000000
--- a/pkgs/by-name/dn/dnslink-std-go/package.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "dnslink";
-  version = "0.6.0";
-  src = fetchFromGitHub {
-    owner = "dnslink-std";
-    repo = "go";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-aATnNDUogNS4jBoWxUAFYFMa2ZS0+th3XH+1KWqwfWQ=";
-  };
-  vendorHash = "sha256-RH55yfIO9jHLbjtEdUF5QpL5ILV5ctX2hBYBJWutmUA=";
-  doCheck = false; # Uses network, unsurprisingly.
-  meta = {
-    changelog = "https://github.com/dnslink-std/go/releases/tag/v${finalAttrs.version}";
-    description = "Reference implementation for DNSLink in golang";
-    homepage = "https://dnslink.org/";
-    license = lib.licenses.mit;
-    mainProgram = "dnslink";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1a3ab9ea37ad..027af45cc5f0 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -721,6 +721,7 @@ mapAliases {
   dleyna-renderer = throw "'dleyna-renderer' has been renamed to/replaced by 'dleyna'"; # Converted to throw 2025-10-27
   dleyna-server = throw "'dleyna-server' has been renamed to/replaced by 'dleyna'"; # Converted to throw 2025-10-27
   dnscrypt-proxy2 = throw "'dnscrypt-proxy2' has been renamed to/replaced by 'dnscrypt-proxy'"; # Converted to throw 2025-10-27
+  dnslink-std-go = throw "'dnslink-std-go' has been removed as it is broken, unmaintained, and upstream archived the project in July 2026"; # Added 2026-09-18
   dnsmon-go = throw "'dnsmon-go' has been removed because upstream archived the project in August 2025."; # Added 2026-09-02
   docker-distribution = throw "'docker-distribution' has been renamed to/replaced by 'distribution'"; # Converted to throw 2025-10-27
   docker-machine-hyperkit = throw "docker-machine-hyperkit has been removed as it only supported x86_64-darwin"; # Added 2026-07-12
