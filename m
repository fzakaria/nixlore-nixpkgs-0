From: "Sam" <30577766+Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] scrutiny-collector-zfs: init at 1.7.2
Date: Tue, 20 Jan 2026 00:20:30 +0000
Message-ID: <481809.patch.945010666bc4@nixpkgs.nixlore.dev>
In-Reply-To: <481809@nixpkgs.nixlore.dev>
References: <481809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481809/commits/945010666bc49f7e26a57bfb5693739ee51fa422
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sc/scrutiny-collector-zfs/package.nix     | 53 +++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/sc/scrutiny-collector-zfs/package.nix

diff --git a/pkgs/by-name/sc/scrutiny-collector-zfs/package.nix b/pkgs/by-name/sc/scrutiny-collector-zfs/package.nix
new file mode 100644
index 000000000000..7ea6d9de37ca
--- /dev/null
+++ b/pkgs/by-name/sc/scrutiny-collector-zfs/package.nix
@@ -0,0 +1,53 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  makeWrapper,
+  zfs,
+  lib,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  version = "1.7.2";
+  pname = "scrutiny-collector-zfs";
+
+  src = fetchFromGitHub {
+    owner = "Starosdev";
+    repo = "scrutiny";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xoXL8yLrYyjpkxLmbFQz/pp2BauJAU82x1FcslHCPoE=";
+  };
+
+  subPackages = "collector/cmd/collector-zfs";
+
+  vendorHash = "sha256-nfL+44lKBmAcScoV0AHotSotQz4Z3kHIpePERuncM6c=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [ "-extldflags=-static" ];
+
+  tags = [ "static" ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp $GOPATH/bin/collector-zfs $out/bin/scrutiny-collector-zfs
+    wrapProgram $out/bin/scrutiny-collector-zfs \
+      --prefix PATH : ${lib.makeBinPath [ zfs ]}
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "ZFS pool metrics collector for Scrutiny";
+    homepage = "https://github.com/Starosdev/scrutiny";
+    changelog = "https://github.com/Starosdev/scrutiny/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ samasaur ];
+    mainProgram = "scrutiny-collector-zfs";
+    platforms = lib.platforms.linux;
+  };
+})
