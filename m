From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] containers-shortnames: init at 2025.03.19
Date: Fri, 25 Sep 2026 16:09:54 +0000
Message-ID: <566901.patch.464de51c34bb@nixpkgs.nixlore.dev>
In-Reply-To: <566901@nixpkgs.nixlore.dev>
References: <566901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566901/commits/464de51c34bbe6fe6b72d7d65a1fac8cac7e4689
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../co/containers-shortnames/package.nix      | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/co/containers-shortnames/package.nix

diff --git a/pkgs/by-name/co/containers-shortnames/package.nix b/pkgs/by-name/co/containers-shortnames/package.nix
new file mode 100644
index 000000000000..fb878af94fc5
--- /dev/null
+++ b/pkgs/by-name/co/containers-shortnames/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "containers-shortnames";
+  version = "2025.03.19";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "containers";
+    repo = "shortnames";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Rq1mMZFo8Eyqxcp+SBa/zrE7OZfbjblfAGPBumjuikk=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 shortnames.conf $out/share/containers/registries.conf.d/000-shortnames.conf
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    shortnames = "${finalAttrs.finalPackage}/share/containers/registries.conf.d/000-shortnames.conf";
+  };
+
+  meta = {
+    description = "Registry alias names for shortnames to fully specified container image names";
+    homepage = "https://github.com/containers/shortnames";
+    license = lib.licenses.asl20;
+    teams = [ lib.teams.podman ];
+    maintainers = [ lib.maintainers.marie ];
+  };
+})
