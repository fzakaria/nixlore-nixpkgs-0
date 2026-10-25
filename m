From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] you-have-mail-cli: drop
Date: Sun, 25 Oct 2026 12:43:20 +0000
Message-ID: <578786.patch.dc9ca1951a22@nixpkgs.nixlore.dev>
In-Reply-To: <578786@nixpkgs.nixlore.dev>
References: <578786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578786/commits/dc9ca1951a225613c64621115742264b0ac18bcb
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/you-have-mail-cli/package.nix | 56 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 2 files changed, 1 insertion(+), 56 deletions(-)
 delete mode 100644 pkgs/by-name/yo/you-have-mail-cli/package.nix

diff --git a/pkgs/by-name/yo/you-have-mail-cli/package.nix b/pkgs/by-name/yo/you-have-mail-cli/package.nix
deleted file mode 100644
index 66ef376c4d5c..000000000000
--- a/pkgs/by-name/yo/you-have-mail-cli/package.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-  go,
-  buildGoModule,
-}:
-
-rustPlatform.buildRustPackage {
-  pname = "you-have-mail-cli";
-  version = "0.3.0";
-
-  src = fetchFromGitHub {
-    owner = "LeanderBB";
-    repo = "you-have-mail-cli";
-    rev = "b338153353495428e2dc0065843553b7821b9d3a";
-    hash = "sha256-YgIztCmL+uJUUXu+BWXLf9f4L7UpuPf0onsfMRtlWkw=";
-  };
-
-  nativeBuildInputs = [
-    rustPlatform.bindgenHook
-    go
-  ];
-
-  goSrpVersion = "0.1.5";
-  postPatch = ''
-    export GOCACHE=$TMPDIR/go-cache
-    export GOPATH="$TMPDIR/go"
-    export GOPROXY=off
-    cp -r --reflink=auto "$goModules" $(echo "$cargoDepsCopy"/*/"go-srp-$goSrpVersion")/go/vendor
-  '';
-
-  goModules =
-    (buildGoModule {
-      pname = "proton-api-rs";
-      version = "0.14.0";
-      src = fetchFromGitHub {
-        owner = "LeanderBB";
-        repo = "proton-api-rs";
-        rev = "4597810e8335118f3c780a04e6d099ae46a7a376";
-        hash = "sha256-PN5+D8PY7ouhvoyhu0X0PsgF8tgptl80cF0w2u8nUqs=";
-      };
-      modRoot = "./go-srp/go/";
-      vendorHash = "sha256-QPj2jq8hWL4kZellM/VwqrO/Oku/JW1Cig1Iv5YSI1U=";
-    }).goModules;
-
-  cargoHash = "sha256-w2hrrFHpgeAPcP/swerZu0VJ34T/9/JeQkipp4IQ2js=";
-
-  meta = {
-    description = "Small application to notify you when you receive an email in your email account";
-    homepage = "https://github.com/LeanderBB/you-have-mail-cli";
-    license = lib.licenses.agpl3Only;
-    mainProgram = "you-have-mail-cli";
-    maintainers = with lib.maintainers; [ baksa ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a276b2f082eb..34a7b311be0d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -3242,6 +3242,7 @@ mapAliases {
   yeahwm = throw "'yeahwm' has been removed, as it was broken and unmaintained upstream."; # Added 2025-06-12
   yojimbo = throw "'yojimbo' has been removed as it used an EOL TLS library and was broken."; # Added 2026-05-06
   yosys-synlig = throw "yosys-synlig has been removed because it is unmaintained upstream and incompatible with current Yosys versions."; # Added 2026-01-06
+  you-have-mail-cli = throw "'you-have-mail-cli' has been removed because it has been archived upstream on 2025-09-15"; # Added 2026-10-25
   youtube-music = lib.warnOnInstantiate "'youtube-music' has been renamed to 'pear-desktop'" pear-desktop; # Added 2025-12-23
   yubikey-manager-qt = throw "'yubikey-manager-qt' has been removed due to being archived upstream. Consider using 'yubioath-flutter' instead."; # Added 2025-06-07
   yubikey-personalization-gui = throw "'yubikey-personalization-gui' has been removed due to being archived upstream. Consider using 'yubioath-flutter' instead."; # Added 2025-06-07
