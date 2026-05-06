From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blogtato: init at 0.1.24
Date: Wed, 06 May 2026 18:57:48 +0000
Message-ID: <517407.patch.bbc850897b58@nixpkgs.nixlore.dev>
In-Reply-To: <517407@nixpkgs.nixlore.dev>
References: <517407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517407/commits/bbc850897b5825f274a8205e5ffd49e5c6eb12c6
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kantord/blogtato
---
 pkgs/by-name/bl/blogtato/package.nix | 76 ++++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/bl/blogtato/package.nix

diff --git a/pkgs/by-name/bl/blogtato/package.nix b/pkgs/by-name/bl/blogtato/package.nix
new file mode 100644
index 000000000000..eb257ce3f6c6
--- /dev/null
+++ b/pkgs/by-name/bl/blogtato/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  makeWrapper,
+
+  gitMinimal,
+  libgit2,
+  openssl,
+  pkg-config,
+  zlib,
+
+  # according to README blogtato can be used almost entirely without jq
+  jq ? null,
+
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "blogtato";
+  version = "0.1.24";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "kantord";
+    repo = "blogtato";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lzefjInuGariix6BOSjgXCD1dR5IJcZhE1VegTuURG8=";
+  };
+
+  cargoHash = "sha256-AZXqyF6LxBLWRo8mMPgdXZ9AK/2b8nv292O6xHQRUUc=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ]
+  ++ lib.optionals (jq != null) [ makeWrapper ];
+
+  buildInputs = [
+    libgit2
+    openssl
+    zlib
+  ];
+
+  env.OPENSSL_NO_VENDOR = 1;
+
+  nativeCheckInputs = [ gitMinimal ] ++ lib.optionals (jq != null) [ jq ];
+
+  checkFlags = lib.optionals (jq == null) [
+    # these tests rely on jq in PATH
+    "--skip=utils::jq::tests::"
+    "--skip=test_ingest_filter_readme_examples"
+  ];
+
+  # yes, this uses both libgit2 and the git cli
+  postInstall = ''
+    wrapProgram $out/bin/blog \
+      --prefix PATH : "${lib.makeBinPath ([ gitMinimal ] ++ lib.optionals (jq != null) [ jq ])}"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI RSS/Atom feed reader inspired by Taskwarrior";
+    homepage = "https://github.com/kantord/blogtato";
+    changelog = "https://github.com/kantord/blogtato/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = with lib.licenses; [
+      asl20
+      # or
+      mit
+    ];
+    maintainers = with lib.maintainers; [ dtomvan ];
+    mainProgram = "blog";
+  };
+})
