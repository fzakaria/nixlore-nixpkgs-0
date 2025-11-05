From: "Nikita Wootten" <me@nikita.computer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stegsnow: init at 20130616-8
Date: Wed, 05 Nov 2025 02:29:10 +0000
Message-ID: <458693.patch.d7bf46e113f3@nixpkgs.nixlore.dev>
In-Reply-To: <458693@nixpkgs.nixlore.dev>
References: <458693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458693/commits/d7bf46e113f357f3ebcd9f3d3b5723275b3fb297
X-GitHub-Login: nikitawootten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stegsnow/package.nix | 55 ++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/st/stegsnow/package.nix

diff --git a/pkgs/by-name/st/stegsnow/package.nix b/pkgs/by-name/st/stegsnow/package.nix
new file mode 100644
index 000000000000..d7db9d1577e2
--- /dev/null
+++ b/pkgs/by-name/st/stegsnow/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "stegsnow";
+  version = "20130616-8";
+
+  src = fetchFromGitLab {
+    domain = "salsa.debian.org";
+    owner = "pkg-security-team";
+    repo = "stegsnow";
+    rev = "debian/${finalAttrs.version}";
+    hash = "sha256-5GmU2HfWSLJ8DwjZZmWW277rJhA73is6606YZAKo4r8=";
+  };
+
+  postPatch = ''
+    for i in $(cat debian/patches/series); do
+      patch -p1 < "debian/patches/$i"
+    done
+
+    substituteInPlace Makefile \
+      --replace-fail 'snow:' 'stegsnow:' \
+
+    mv snow.1 stegsnow.1
+  '';
+
+  makeFlags = [
+    "CC=${stdenv.cc.targetPrefix}cc"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 stegsnow $out/bin/stegsnow
+    install -Dm644 stegsnow.1 $out/share/man/man1/stegsnow.1
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Conceal messages in ASCII text by appending whitespace to the end of lines";
+    # Long description via homepage
+    longDescription = ''
+      The program SNOW is used to conceal messages in ASCII text by appending whitespace to the end of lines.
+      Because spaces and tabs are generally not visible in text viewers, the message is effectively hidden from casual observers.
+      And if the built-in encryption is used, the message cannot be read even if it is detected.
+    '';
+    homepage = "https://darkside.com.au/snow/";
+    license = licenses.asl20;
+    platforms = lib.platforms.all;
+    maintainers = with maintainers; [ nikitawootten ];
+    mainProgram = "stegsnow";
+  };
+})
