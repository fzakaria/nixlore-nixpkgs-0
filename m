From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] krunkit: init at 0.2.0
Date: Tue, 12 Aug 2025 04:52:59 +0000
Message-ID: <432992.patch.93a505f492cf@nixpkgs.nixlore.dev>
In-Reply-To: <432992@nixpkgs.nixlore.dev>
References: <432992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432992/commits/93a505f492cfba954054dcb2f9e7eacc34120f45
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/krunkit/package.nix | 72 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  4 ++
 2 files changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/kr/krunkit/package.nix

diff --git a/pkgs/by-name/kr/krunkit/package.nix b/pkgs/by-name/kr/krunkit/package.nix
new file mode 100644
index 000000000000..da3aad475cac
--- /dev/null
+++ b/pkgs/by-name/kr/krunkit/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  asciidoctor,
+  buildah,
+  buildah-unwrapped,
+  cargo,
+  libkrun,
+  makeWrapper,
+  rustc,
+  sigtool,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "krunkit";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "containers";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-oT9/0EonR2GZRAB5fro0rmBZNx3hFszvy6XOqNu+buE=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit src;
+    hash = "sha256-3nQC2bZLXHD1/ugcm30fBv8Cx1xNuC5r0AimXk8LM7M=";
+  };
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    cargo
+    rustc
+    asciidoctor
+    makeWrapper
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ sigtool ];
+
+  buildInputs = [
+    libkrun
+  ];
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  env.NIX_LDFLAGS = "-L${libkrun}/lib";
+
+  postInstall = ''
+    mkdir -p $out/share/krunkit/containers
+    install -D -m755 ${buildah-unwrapped.src}/docs/samples/registries.conf $out/share/krunkit/containers/registries.conf
+    install -D -m755 ${buildah-unwrapped.src}/tests/policy.json $out/share/krunkit/containers/policy.json
+  '';
+
+  # It attaches entitlements with codesign and strip removes those,
+  # voiding the entitlements and making it non-operational.
+  dontStrip = stdenv.hostPlatform.isDarwin;
+
+  postFixup = ''
+    wrapProgram $out/bin/krunkit \
+      --prefix PATH : ${lib.makeBinPath [ buildah ]} \
+  '';
+
+  meta = {
+    description = "Launch configurable virtual machines with libkrun";
+    homepage = "https://github.com/containers/krunkit";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ booxter ];
+    platforms = libkrun.meta.platforms;
+    mainProgram = "krunkit";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4a7a5c9e0ecf..526bb03ebda6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10827,6 +10827,10 @@ with pkgs;
 
   libkrun-sev = libkrun.override { sevVariant = true; };
 
+  krunkit = callPackage ../by-name/kr/krunkit/package.nix {
+    inherit (darwin) sigtool;
+  };
+
   linthesia = callPackage ../games/linthesia/default.nix { };
 
   projecteur = libsForQt5.callPackage ../os-specific/linux/projecteur { };
