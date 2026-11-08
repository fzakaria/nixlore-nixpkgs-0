From: "nix-julia" <nix-julia2@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paqet: remove
Date: Sun, 08 Nov 2026 15:25:20 +0000
Message-ID: <584973.patch.aff48ac1cbec@nixpkgs.nixlore.dev>
In-Reply-To: <584973@nixpkgs.nixlore.dev>
References: <584973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584973/commits/aff48ac1cbecd5952b182d0f4529796cf791334b
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paqet/package.nix | 44 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 44 deletions(-)
 delete mode 100644 pkgs/by-name/pa/paqet/package.nix

diff --git a/pkgs/by-name/pa/paqet/package.nix b/pkgs/by-name/pa/paqet/package.nix
deleted file mode 100644
index 4fd05bda6771..000000000000
--- a/pkgs/by-name/pa/paqet/package.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildGoModule,
-  fetchFromGitHub,
-  libpcap,
-  installShellFiles,
-  nix-update-script,
-}:
-buildGoModule (finalAttrs: {
-  pname = "paqet";
-  version = "1.0.0-alpha.21";
-  src = fetchFromGitHub {
-    owner = "hanselime";
-    repo = "paqet";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-NxJ4bSMXmG1s/qhjux5nAZ+sU9fH8YjW3lp6CCDRock=";
-  };
-
-  vendorHash = "sha256-0LWsN8c7RWMBL2EOzK/uQKFSXozRwfMFYtCNxf8zPnY=";
-
-  nativeBuildInputs = [ installShellFiles ];
-  buildInputs = [ libpcap ];
-
-  postInstall = ''
-    mv $out/bin/cmd $out/bin/paqet
-  ''
-  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd paqet \
-      --bash <($out/bin/paqet completion bash) \
-      --fish <($out/bin/paqet completion fish) \
-      --zsh  <($out/bin/paqet completion zsh)
-  '';
-
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version=unstable" ]; };
-
-  meta = {
-    description = "Bidirectional Packet-level proxy built using raw sockets in Go";
-    mainProgram = "paqet";
-    homepage = "https://github.com/hanselime/paqet";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ nix-julia ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 06a3ae4b104f..b819ae4c86b2 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2111,6 +2111,7 @@ mapAliases {
   paper-gtk-theme = throw "'paper-gtk-theme' has been removed because its source is no longer available"; # Added 2026-07-30
   paper-plane = throw "'paper-plane' has been removed as it is unmaintained upstream and depends on vulnerable tdlib version."; # Added 2026-02-26
   paperless-ng = throw "'paperless-ng' has been renamed to/replaced by 'paperless-ngx'"; # Converted to throw 2025-10-27
+  paqet = throw "'paqet' has been removed due to lack of users"; # Added 2026-11-09
   parcellite = throw "'parcellite' was remove due to lack of maintenance and relying on gtk2"; # Added 2025-10-03
   pascube = throw "pascube has been merged into goverlay"; # added 2026-06-29
   patchage = throw "'patchage' has been removed as it depended on the deprecated gtk2 via gtkmm2"; # Added 2026-08-09
