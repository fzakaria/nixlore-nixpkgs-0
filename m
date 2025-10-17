From: "noahpro" <noahpro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tofi-emoji: add tofi-emoji package
Date: Fri, 17 Oct 2025 09:34:15 +0000
Message-ID: <452873.patch.27d7fb782a03@nixpkgs.nixlore.dev>
In-Reply-To: <452873@nixpkgs.nixlore.dev>
References: <452873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452873/commits/27d7fb782a03ae28f556f52e706121720ba68f31
X-GitHub-Login: noahpro99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        |  5 ++
 pkgs/by-name/to/tofi-emoji/package.nix | 78 ++++++++++++++++++++++++++
 2 files changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/to/tofi-emoji/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6bd31cb1083d..32d15d725b39 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18670,6 +18670,11 @@
     github = "noahgitsham";
     githubId = 73707948;
   };
+  noahpro99 = {
+    name = "Noah Provenzano";
+    github = "noahpro99";
+    githubId = 22966838;
+  };
   nobbz = {
     name = "Norbert Melzer";
     email = "timmelzer+nixpkgs@gmail.com";
diff --git a/pkgs/by-name/to/tofi-emoji/package.nix b/pkgs/by-name/to/tofi-emoji/package.nix
new file mode 100644
index 000000000000..89059dc4ca91
--- /dev/null
+++ b/pkgs/by-name/to/tofi-emoji/package.nix
@@ -0,0 +1,78 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  fetchFromGitHub,
+  tofi,
+  wl-clipboard,
+  wtype,
+  gawk,
+  coreutils,
+  gnused,
+}:
+
+let
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "noahpro99";
+    repo = "tofi-emoji";
+    rev = "275b8ca9dd67ac26683c9b498bf3528529735305";
+    hash = "sha256-LhVeA5m5wTSMjH/w20hyITCkVxStSGgM6HqNmbmGrV8=";
+  };
+
+  emojiTest = fetchurl {
+    url = "https://unicode.org/Public/emoji/15.1/emoji-test.txt";
+    sha256 = "sha256-2HbuJJqijqp2z6bfqnAoR6jROwYqpIjUZdA5XugTftk=";
+  };
+in
+stdenv.mkDerivation {
+  pname = "tofi-emoji";
+  inherit version src;
+
+  buildInputs = [
+    tofi
+    wl-clipboard
+    wtype
+    gawk
+    coreutils
+    gnused
+  ];
+
+  dontBuild = true;
+
+  postPatch = ''
+    patchShebangs scripts
+
+    # Substitute binary paths
+    substituteInPlace scripts/tofi-emoji \
+      --replace-fail 'tofi ' '${tofi}/bin/tofi ' \
+      --replace-fail 'wl-copy' '${wl-clipboard}/bin/wl-copy' \
+      --replace-fail 'wtype' '${wtype}/bin/wtype' \
+      --replace-fail 'cut ' '${coreutils}/bin/cut ' \
+      --replace-fail 'sed ' '${gnused}/bin/sed ' \
+      --replace-fail 'TOFI_EMOJI_CACHE_HELPER:-tofi-emoji-cache' 'TOFI_EMOJI_CACHE_HELPER:-$out/bin/tofi-emoji-cache'
+
+    substituteInPlace scripts/build-emoji-cache \
+      --replace-fail 'gawk' '${gawk}/bin/gawk' \
+      --replace-fail 'TOFI_EMOJI_UNICODE_FILE:-}' 'TOFI_EMOJI_UNICODE_FILE:-${emojiTest}}'
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 scripts/tofi-emoji $out/bin/tofi-emoji
+    install -Dm755 scripts/build-emoji-cache $out/bin/tofi-emoji-cache
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Emoji picker for Wayland using tofi";
+    homepage = "https://github.com/noahpro/tofi-emoji";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ noahpro99 ];
+    platforms = lib.platforms.linux;
+    mainProgram = "tofi-emoji";
+  };
+}
