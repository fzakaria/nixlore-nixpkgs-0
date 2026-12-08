From: "Florent Clairambault" <florent.clairambault@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] solidping: init at 0.65.0
Date: Tue, 08 Dec 2026 09:00:49 +0000
Message-ID: <599126.patch.bcd34a859c69@nixpkgs.nixlore.dev>
In-Reply-To: <599126@nixpkgs.nixlore.dev>
References: <599126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599126/commits/bcd34a859c6975166fa772128912471d967cbbc7
X-GitHub-Login: fclairamb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/so/solidping/package.nix | 59 +++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/so/solidping/package.nix

diff --git a/pkgs/by-name/so/solidping/package.nix b/pkgs/by-name/so/solidping/package.nix
new file mode 100644
index 000000000000..adba90b2f778
--- /dev/null
+++ b/pkgs/by-name/so/solidping/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildGoModule,
+  fetchurl,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "solidping";
+  version = "0.65.0";
+
+  # The release source tarball holds the built web assets and server/vendor,
+  # so the build needs neither bun nor a vendorHash.
+  src = fetchurl {
+    url = "https://github.com/fclairamb/solidping/releases/download/v${finalAttrs.version}/solidping-${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-+RfQ5gAxwMT6fPffHKI+qF/XWTETlIBB89FDweS8Blk=";
+  };
+
+  sourceRoot = "solidping-${finalAttrs.version}/server";
+
+  vendorHash = null;
+
+  __structuredAttrs = true;
+
+  subPackages = [ "." ];
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/fclairamb/solidping/server/internal/version.Version=${finalAttrs.version}"
+  ];
+
+  # The main package is the module github.com/fclairamb/solidping/server,
+  # so Go names the binary "server".
+  postInstall = ''
+    mv $out/bin/server $out/bin/solidping
+  '';
+
+  # Tests need network access and a PostgreSQL server.
+  doCheck = false;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Self-hosted uptime monitoring with status pages, incidents and on-call";
+    homepage = "https://www.solidping.io";
+    changelog = "https://github.com/fclairamb/solidping/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "solidping";
+    maintainers = with lib.maintainers; [ fclairamb ];
+    platforms = lib.platforms.unix;
+  };
+})
