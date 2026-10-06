From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adno: init at 1.0.6
Date: Tue, 06 Oct 2026 12:59:03 +0000
Message-ID: <570871.patch.162bf0d7e66c@nixpkgs.nixlore.dev>
In-Reply-To: <570871@nixpkgs.nixlore.dev>
References: <570871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570871/commits/162bf0d7e66c92f378beb0cc352ff1d46abc494e
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adno/package.nix | 57 ++++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/ad/adno/package.nix

diff --git a/pkgs/by-name/ad/adno/package.nix b/pkgs/by-name/ad/adno/package.nix
new file mode 100644
index 000000000000..a85a10aeb881
--- /dev/null
+++ b/pkgs/by-name/ad/adno/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  python3,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "adno";
+  version = "1.0.6";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "adnodev";
+    repo = "adno";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FO93b3uQb6eX/BDoFc3ueoqePKEGNi4+SxObeUQ0hjA=";
+  };
+
+  npmDepsHash = "sha256-5UOxzIWb2gU+YsvNOWC7SqZVWP2kYa+vzTNPdzBKNko=";
+
+  postInstall = ''
+    mkdir -p "$out/bin" "$out/share/adno"
+    cp -r dist/. "$out/share/adno/"
+
+    cat > "$out/bin/adno" <<'EOF'
+    set -euo pipefail
+
+    export PYTHONDONTWRITEBYTECODE=1
+
+    host="''${ADNO_HOST-127.0.0.1}"
+    port="''${ADNO_PORT-8080}"
+
+    exec ${lib.getExe python3} -m http.server "$port" \
+      --bind "$host" \
+      --directory "${placeholder "out"}/share/adno" \
+      "$@"
+    EOF
+
+    chmod +x "$out/bin/adno"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Web application for viewing, editing and sharing narratives and pathways on static images and IIIF images";
+    homepage = "https://github.com/adnodev/adno";
+    changelog = "https://github.com/adnodev/adno/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    mainProgram = "adno";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ eljamm ];
+    teams = with lib.teams; [ ngi ];
+  };
+})
