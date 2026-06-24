From: "nix-julia" <nix-julia2@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sing-box_unstable: init at 1.14.0-alpha.34
Date: Wed, 24 Jun 2026 19:04:30 +0000
Message-ID: <535040.patch.25bbf24fbbb9@nixpkgs.nixlore.dev>
In-Reply-To: <535040@nixpkgs.nixlore.dev>
References: <535040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535040/commits/25bbf24fbbb95345527ce556515f15b2e815231f
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sing-box_unstable/package.nix | 82 +++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/si/sing-box_unstable/package.nix

diff --git a/pkgs/by-name/si/sing-box_unstable/package.nix b/pkgs/by-name/si/sing-box_unstable/package.nix
new file mode 100644
index 000000000000..49c2fdd89017
--- /dev/null
+++ b/pkgs/by-name/si/sing-box_unstable/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  coreutils,
+  nix-update-script,
+  nixosTests,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "sing-box_unstable";
+  version = "1.14.0-alpha.34";
+
+  src = fetchFromGitHub {
+    owner = "SagerNet";
+    repo = "sing-box";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QwG46iZtc5jqWar/28/K9STZHWnLUwofHBlR2mE5lYs=";
+  };
+
+  vendorHash = "sha256-c99as3LIzPR/IZel76rEOJ/kHmxE0fwJV84eSPG98Ls=";
+
+  __structuredAttrs = true;
+
+  tags = [
+    "with_gvisor"
+    "with_quic"
+    "with_dhcp"
+    "with_wireguard"
+    "with_utls"
+    "with_acme"
+    "with_clash_api"
+    "with_tailscale"
+    "with_ccm"
+    "with_ocm"
+    "with_cloudflared"
+    "badlinkname"
+    "tfogo_checklinkname0"
+  ];
+
+  subPackages = [
+    "cmd/sing-box"
+  ];
+
+  env.CGO_ENABLED = 0;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  ldflags = [
+    "-X=github.com/sagernet/sing-box/constant.Version=${finalAttrs.version}"
+    "-X=internal/godebug.defaultGODEBUG=multipathtcp=0"
+    "-checklinkname=0"
+  ];
+
+  postInstall = ''
+    installShellCompletion release/completions/sing-box.{bash,fish,zsh}
+
+    substituteInPlace release/config/sing-box{,@}.service \
+      --replace-fail "/usr/bin/sing-box" "$out/bin/sing-box" \
+      --replace-fail "/bin/kill" "${coreutils}/bin/kill"
+    install -Dm444 -t "$out/lib/systemd/system/" release/config/sing-box{,@}.service
+
+    install -Dm444 release/config/sing-box.rules $out/share/polkit-1/rules.d/sing-box.rules
+    install -Dm444 release/config/sing-box-split-dns.xml $out/share/dbus-1/system.d/sing-box-split-dns.conf
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { extraArgs = [ "--version=unstable" ]; };
+    tests = { inherit (nixosTests) sing-box_unstable; };
+  };
+
+  meta = {
+    homepage = "https://sing-box.sagernet.org";
+    description = "Universal proxy platform";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      nix-julia
+    ];
+    mainProgram = "sing-box";
+  };
+})
