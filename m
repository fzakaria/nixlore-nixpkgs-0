From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] norouter: drop
Date: Mon, 29 Sep 2025 23:30:37 +0000
Message-ID: <447343.patch.fb89da422c96@nixpkgs.nixlore.dev>
In-Reply-To: <447343@nixpkgs.nixlore.dev>
References: <447343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447343/commits/fb89da422c9648051aee0532be1d404581874e2a
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has been marked broken for a full release cycle.

Dropping per RFC 180.
---
 pkgs/by-name/no/norouter/package.nix | 40 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 40 deletions(-)
 delete mode 100644 pkgs/by-name/no/norouter/package.nix

diff --git a/pkgs/by-name/no/norouter/package.nix b/pkgs/by-name/no/norouter/package.nix
deleted file mode 100644
index 12ad91496a84..000000000000
--- a/pkgs/by-name/no/norouter/package.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "norouter";
-  version = "0.6.5";
-
-  src = fetchFromGitHub {
-    owner = "norouter";
-    repo = "norouter";
-    rev = "v${version}";
-    sha256 = "sha256-EY/Yfyaz2DeQKHJ4awpQDbrVkse9crIZlLzfviPy3Tk=";
-  };
-
-  vendorHash = "sha256-RxrmYfEm1Maq8byoLXUr5RfXcwgqpCcAq5enMnl9V9E=";
-
-  subPackages = [ "cmd/norouter" ];
-  doInstallCheck = true;
-  installCheckPhase = ''
-    runHook preInstallCheck
-
-    $out/bin/norouter --version | grep ${version} > /dev/null
-
-    runHook postInstallCheck
-  '';
-
-  meta = with lib; {
-    # Doesn't build with Go >=1.21
-    # https://github.com/norouter/norouter/issues/165
-    broken = true;
-    description = "Tool to handle unprivileged networking by using multiple loopback addresses";
-    homepage = "https://github.com/norouter/norouter";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ ];
-    mainProgram = "norouter";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b72e42479277..b85d3d9134c9 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1882,6 +1882,7 @@ mapAliases {
   nomad_1_6 = throw "nomad_1_6 is no longer supported upstream. You can switch to using a newer version of the nomad package, or revert to older nixpkgs if you cannot upgrade"; # Added 2025-02-02
   nomad_1_7 = throw "nomad_1_7 is no longer supported upstream. You can switch to using a newer version of the nomad package, or revert to older nixpkgs if you cannot upgrade"; # Added 2025-03-27
   nomad_1_8 = throw "nomad_1_8 is no longer supported upstream. You can switch to using a newer version of the nomad package, or revert to older nixpkgs if you cannot upgrade"; # Added 2025-03-27
+  norouter = throw "norouter has been removed because it has been marked as broken since at least November 2024."; # Added 2025-09-29
   noto-fonts-cjk = throw "'noto-fonts-cjk' has been renamed to/replaced by 'noto-fonts-cjk-sans'"; # Converted to throw 2024-10-17
   noto-fonts-emoji = noto-fonts-color-emoji; # Added 2023-09-09
   noto-fonts-extra = noto-fonts; # Added 2023-04-08
