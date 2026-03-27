From: "npilosov" <npilosov@rutube.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] luxtorpeda: init at 76.2.0
Date: Fri, 27 Mar 2026 23:34:36 +0000
Message-ID: <504250.patch.ddb7196fec21@nixpkgs.nixlore.dev>
In-Reply-To: <504250@nixpkgs.nixlore.dev>
References: <504250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504250/commits/ddb7196fec21e21c8fb1d490d411de44ac1f9245
X-GitHub-Login: neovim-btw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        |  5 ++
 pkgs/by-name/lu/luxtorpeda/package.nix | 99 ++++++++++++++++++++++++++
 2 files changed, 104 insertions(+)
 create mode 100644 pkgs/by-name/lu/luxtorpeda/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 79912e3c2ab9..f4f433b00027 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19046,6 +19046,11 @@
     githubId = 1771772;
     name = "Alexander Ben Nasrallah";
   };
+  neovim-btw = {
+    github = "neovim-btw";
+    githubId = 270734577;
+    name = "neovim-btw";
+  };
   nerdypepper = {
     email = "nerdy@peppe.rs";
     github = "oppiliappan";
diff --git a/pkgs/by-name/lu/luxtorpeda/package.nix b/pkgs/by-name/lu/luxtorpeda/package.nix
new file mode 100644
index 000000000000..c9ee503636e5
--- /dev/null
+++ b/pkgs/by-name/lu/luxtorpeda/package.nix
@@ -0,0 +1,99 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  writeScript,
+  autoPatchelfHook,
+  xz,
+  libGL,
+  libx11,
+  libxcursor,
+  libxinerama,
+  libxext,
+  libxrandr,
+  libxrender,
+  libxi,
+  libxfixes,
+  libxkbcommon,
+  vulkan-loader,
+  alsa-lib,
+  libpulseaudio,
+  udev,
+  dbus,
+  speechd,
+  fontconfig,
+  steamDisplayName ? "Luxtorpeda",
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "luxtorpeda";
+  version = "76.2.0";
+
+  src = fetchzip {
+    url = "https://github.com/luxtorpeda-dev/luxtorpeda/releases/download/v${finalAttrs.version}/luxtorpeda-v${finalAttrs.version}.tar.xz";
+    hash = "sha256-l1q+/+5TvSIvyEkVGNRKnGWygRjqXzj4bKfZfk9Zrd4=";
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  buildInputs = [
+    xz
+    libGL
+    libx11
+    libxcursor
+    libxinerama
+    libxext
+    libxrandr
+    libxrender
+    libxi
+    libxfixes
+    libxkbcommon
+    vulkan-loader
+    alsa-lib
+    libpulseaudio
+    udev
+    dbus
+    speechd
+    fontconfig
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  outputs = [
+    "out"
+    "steamcompattool"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    echo "${finalAttrs.pname} should not be installed into environments. Please use programs.steam.extraCompatPackages instead." > $out
+
+    mkdir -p $steamcompattool
+    cp -r . $steamcompattool/
+
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    substituteInPlace "$steamcompattool/compatibilitytool.vdf" \
+      --replace-fail "Luxtorpeda" "${steamDisplayName}"
+  '';
+
+  passthru.updateScript = writeScript "update-luxtorpeda" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p curl jq common-updater-scripts
+    repo="https://api.github.com/repos/luxtorpeda-dev/luxtorpeda/releases"
+    version="$(curl -sL ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "$repo" | jq 'map(select(.prerelease == false)) | .[0].tag_name' --raw-output | sed 's/^v//')"
+    update-source-version luxtorpeda "$version"
+  '';
+
+  meta = {
+    description = "Steam Play compatibility tool to run games using native Linux engines (for use with programs.steam.extraCompatPackages)";
+    homepage = "https://github.com/luxtorpeda-dev/luxtorpeda";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ neovim-btw ];
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
