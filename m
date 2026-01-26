From: "Saad Nadeem" <saadndm.sn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] elephant: init at 2.19.2
Date: Mon, 26 Jan 2026 00:01:58 +0000
Message-ID: <483810.patch.a23eb2568bcc@nixpkgs.nixlore.dev>
In-Reply-To: <483810@nixpkgs.nixlore.dev>
References: <483810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483810/commits/a23eb2568bcca41001b4674b14a4c9a5bc1927f1
X-GitHub-Login: saadndm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Adam C. Stephens
<adamcstephens@users.noreply.github.com>
---
 pkgs/by-name/el/elephant/package.nix | 131 +++++++++++++++++++++++++++
 1 file changed, 131 insertions(+)
 create mode 100644 pkgs/by-name/el/elephant/package.nix

diff --git a/pkgs/by-name/el/elephant/package.nix b/pkgs/by-name/el/elephant/package.nix
new file mode 100644
index 000000000000..2d589e3d171b
--- /dev/null
+++ b/pkgs/by-name/el/elephant/package.nix
@@ -0,0 +1,131 @@
+{
+  enableArchLinuxPkgs ? false,
+  enableDnfPackages ? false,
+  enable1password ? false,
+  enableBitwarden ? true,
+  enableBluetooth ? true,
+  enableBookmarks ? true,
+  enableCalc ? true,
+  enableClipboard ? true,
+  enableDesktopApplications ? true,
+  enableFiles ? true,
+  enableMenus ? true,
+  enableNiriActions ? true,
+  enableNiriSessions ? true,
+  enableProviderList ? true,
+  enableRunner ? true,
+  enableSnippets ? true,
+  enableSymbols ? true,
+  enableTodo ? true,
+  enableUnicode ? true,
+  enableWebsearch ? true,
+  enableWindows ? true,
+
+  bluez,
+  buildGoModule,
+  fd,
+  fetchFromGitHub,
+  imagemagick,
+  lib,
+  libqalculate,
+  makeWrapper,
+  nix-update-script,
+  protobuf,
+  protoc-gen-go,
+  wl-clipboard,
+}:
+let
+  providerMap = {
+    "1password" = enable1password;
+    "archlinuxpkgs" = enableArchLinuxPkgs;
+    "bitwarden" = enableBitwarden;
+    "bluetooth" = enableBluetooth;
+    "bookmarks" = enableBookmarks;
+    "calc" = enableCalc;
+    "clipboard" = enableClipboard;
+    "desktopapplications" = enableDesktopApplications;
+    "dnfpackages" = enableDnfPackages;
+    "files" = enableFiles;
+    "menus" = enableMenus;
+    "niriactions" = enableNiriActions;
+    "nirisessions" = enableNiriSessions;
+    "providerlist" = enableProviderList;
+    "runner" = enableRunner;
+    "snippets" = enableSnippets;
+    "symbols" = enableSymbols;
+    "todo" = enableTodo;
+    "unicode" = enableUnicode;
+    "websearch" = enableWebsearch;
+    "windows" = enableWindows;
+  };
+
+  enabledProviders = lib.filterAttrs (_: enabled: enabled) providerMap;
+  enabledProvidersList = lib.concatStringsSep " " (lib.attrNames enabledProviders);
+
+  runtimeDeps =
+    lib.optionals enableFiles [ fd ]
+    ++ lib.optionals enableBluetooth [ bluez ]
+    ++ lib.optionals enableCalc [ libqalculate ]
+    ++ lib.optionals enableClipboard [
+      wl-clipboard
+      imagemagick
+    ];
+
+in
+buildGoModule (finalAttrs: {
+  pname = "elephant";
+  version = "2.19.2";
+
+  src = fetchFromGitHub {
+    owner = "abenz1267";
+    repo = "elephant";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-hs1Re7ltWYFBsiwDsK3Qb3/KgZ4E2HY7cFB/M8JWSu4=";
+  };
+
+  vendorHash = "sha256-tO+5x2FIY1UBvWl9x3ZSpHwTWUlw1VNDTi9+2uY7xdU=";
+
+  buildInputs = [ protobuf ];
+  nativeBuildInputs = [
+    makeWrapper
+    protoc-gen-go
+  ];
+
+  subPackages = [ "cmd/elephant" ];
+
+  postBuild = ''
+    echo "Building providers: ${enabledProvidersList}"
+
+    mkdir -p $out/lib/elephant/providers
+    for provider in ${enabledProvidersList}; do
+      [ -z "$provider" ] && continue
+      if [ -d "internal/providers/$provider" ]; then
+        echo "Building provider: $provider"
+        go build -buildmode=plugin -o "$out/lib/elephant/providers/$provider.so" ./internal/providers/"$provider" || exit 1
+      fi
+    done
+  '';
+
+  postInstall = ''
+    wrapProgram $out/bin/elephant \
+      --prefix PATH : ${lib.makeBinPath runtimeDeps} \
+      --set ELEPHANT_PROVIDER_DIR "$out/lib/elephant/providers"
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Data provider service and backend for building custom application launchers";
+    changelog = "https://github.com/abenz1267/elephant/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/abenz1267/elephant";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      adamcstephens
+      saadndm
+    ];
+    mainProgram = "elephant";
+  };
+})
