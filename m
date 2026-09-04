From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] dnsvizor: init at 0-unstable-2026-09-28
Date: Fri, 04 Sep 2026 14:59:08 +0000
Message-ID: <559923.patch.8850fdc68778@nixpkgs.nixlore.dev>
In-Reply-To: <559923@nixpkgs.nixlore.dev>
References: <559923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559923/commits/8850fdc68778751ba407b6347e4c6ec1d7a41429
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnsvizor/package.nix | 171 +++++++++++++++++++++++++++
 1 file changed, 171 insertions(+)
 create mode 100644 pkgs/by-name/dn/dnsvizor/package.nix

diff --git a/pkgs/by-name/dn/dnsvizor/package.nix b/pkgs/by-name/dn/dnsvizor/package.nix
new file mode 100644
index 000000000000..f1b53b9c101e
--- /dev/null
+++ b/pkgs/by-name/dn/dnsvizor/package.nix
@@ -0,0 +1,171 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkgsStatic,
+  ocamlPackages,
+  dune_3,
+  solo5,
+  target ? "hvt",
+}:
+
+stdenv.mkDerivation {
+  pname = "dnsvizor";
+  version = "0-unstable-2026-09-28";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "robur-coop";
+    repo = "dnsvizor";
+    rev = "83b32596c4a08c080067e1cd36fe5788b90cdd78";
+    hash = "sha256-phZ46j/8q5Rg1AXg5zTKy6a3xlnJdwZtnIadg2jaQss=";
+  };
+
+  nativeBuildInputs =
+    with ocamlPackages;
+    [
+      crunch.bin
+      findlib
+      mirage
+      ocaml
+      ocaml-solo5
+    ]
+    ++ [
+      dune_3
+    ];
+
+  buildInputs =
+    let
+      preBuild = ''
+        cat > dune-workspace <<EOF
+        (lang dune 3.0)
+        (context (default (name solo5) (toolchain solo5)))
+        EOF
+      '';
+    in
+    with ocamlPackages;
+    [
+      angstrom
+      arp
+      charrua
+      charrua-server
+      cmdliner-stdlib
+      (digestif.overrideAttrs (prev: {
+        inherit preBuild;
+
+        nativeBuildInputs = prev.nativeBuildInputs ++ [ ocaml-solo5 ];
+
+        doCheck = false;
+      }))
+      dns
+      dns-certify
+      dns-client
+      dns-client-mirage
+      dns-mirage
+      dns-resolver
+      dns-server
+      dns-stub
+      dns-tsig
+      dnssec
+      duration
+      ethernet
+      http-mirage-client
+      logs
+      lwt
+      metrics
+      metrics-lwt
+      mirage
+      (mirage-bootvar.overrideAttrs (prev: {
+        inherit preBuild;
+
+        nativeBuildInputs = prev.nativeBuildInputs ++ [ ocaml-solo5 ];
+
+        buildInputs = [ ocamlPackages.mirage-solo5 ];
+
+        doCheck = false;
+      }))
+      mirage-crypto-rng-mirage
+      mirage-kv-mem
+      mirage-logs
+      mirage-mtime
+      mirage-net-solo5
+      mirage-ptime
+      mirage-runtime
+      mirage-sleep
+      mirage-solo5
+      multipart_form
+      paf
+      tcpip
+      tyxml
+      utcp
+      (zarith.overrideAttrs (prev: {
+        preConfigure = ''
+          export PATH=${ocaml-solo5}/lib/ocaml-solo5/bin:$PATH
+        '';
+
+        # use solo5-sysroot layout (see ocaml-solo5 setup hook)
+        configureFlags = [
+          "-installdir ${placeholder "out"}/lib/ocaml/${ocaml.version}/solo5-sysroot/lib"
+        ];
+
+        nativeBuildInputs = prev.nativeBuildInputs ++ [ ocaml-solo5 ];
+
+        propagatedBuildInputs = [
+          ((pkgsStatic.gmp.override { cxx = false; }).overrideAttrs {
+            # stack protector canary slot at %fs:0x28 does not exist in solo5 unikernel
+            hardeningDisable = [ "stackprotector" ];
+          })
+        ];
+
+        preInstall = "mkdir -p $out/lib/ocaml/${ocaml.version}/solo5-sysroot/lib";
+      }))
+    ];
+
+  dontAddPrefix = true;
+  configureScript = "mirage configure";
+  configureFlags = [
+    "-f"
+    "config.ml"
+    "--utcp"
+    "-t"
+    target
+  ];
+
+  buildFlags = [ "build" ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 dist/dnsvizor.${target} $out/share/mirageos/dnsvizor.${target}
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ solo5 ];
+  installCheckPhase = ''
+    runHook preInstallCheck
+    solo5-elftool query-abi $out/share/mirageos/dnsvizor.${target} | grep '"target": "${target}"'
+    solo5-elftool query-manifest $out/share/mirageos/dnsvizor.${target} | grep '"type": "NET_BASIC"'
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "DNSmasq-like MirageOS unikernel";
+    homepage = "https://github.com/robur-coop/dnsvizor";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.stepbrobd ];
+    teams = [ lib.teams.ngi ];
+    inherit (ocamlPackages.ocaml-solo5.meta) platforms;
+    broken =
+      !lib.elem target [
+        "hvt"
+        "spt"
+        "virtio"
+        "muen" # builds fine but cannot boot without muen
+        # "xen" # need mirage-xen 9
+        # "unix" # need mirage-net-unix
+        # "genode" # need another toolchain?
+      ];
+  };
+}
