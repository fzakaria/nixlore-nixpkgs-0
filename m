From: "Panagiotis Moustafellos" <pmoust@nofire.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] brig: remove
Date: Sun, 01 Nov 2026 16:49:48 +0000
Message-ID: <581828.patch.5532b4e93a15@nixpkgs.nixlore.dev>
In-Reply-To: <581828@nixpkgs.nixlore.dev>
References: <581828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581828/commits/5532b4e93a150ddbfc9856371e09bae849aeb30b
X-GitHub-Login: pmoust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has been unmaintained since 2023 and says so:
https://github.com/sahib/brig/issues/122#issuecomment-1575540994
The last release, 0.4.1, is from 2020. The attribute is reused by the
next commit for a different project of the same name.
---
 pkgs/by-name/br/brig/package.nix | 61 --------------------------------
 1 file changed, 61 deletions(-)
 delete mode 100644 pkgs/by-name/br/brig/package.nix

diff --git a/pkgs/by-name/br/brig/package.nix b/pkgs/by-name/br/brig/package.nix
deleted file mode 100644
index ae10fcbde46a..000000000000
--- a/pkgs/by-name/br/brig/package.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "brig";
-  version = "0.4.1";
-
-  src = fetchFromGitHub {
-    owner = "sahib";
-    repo = "brig";
-    rev = "v${finalAttrs.version}";
-    sha256 = "0gi39jmnzqrgj146yw8lcmgmvzx7ii1dgw4iqig7kx8c0jiqi600";
-  };
-
-  vendorHash = null;
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  subPackages = [ "." ];
-
-  ldflags = [
-    "-s"
-    "-w"
-  ]
-  ++ lib.mapAttrsToList (n: v: "-X github.com/sahib/brig/version.${n}=${v}") {
-    Major = lib.versions.major finalAttrs.version;
-    Minor = lib.versions.minor finalAttrs.version;
-    Patch = lib.versions.patch finalAttrs.version;
-    ReleaseType = "";
-    BuildTime = "1970-01-01T00:00:00+0000";
-    GitRev = finalAttrs.src.rev;
-  };
-
-  postInstall = ''
-    installShellCompletion --cmd brig \
-      --bash $src/autocomplete/bash_autocomplete \
-      --zsh $src/autocomplete/zsh_autocomplete
-  '';
-
-  # There are no tests for the brig executable.
-  doCheck = false;
-
-  meta = {
-    description = "File synchronization on top of IPFS with a git-like interface and a FUSE filesystem";
-    longDescription = ''
-      brig is a distributed and secure file synchronization tool with a version
-      control system. It is based on IPFS, written in Go and will feel familiar
-      to git users. Think of it as a swiss army knife for file synchronization
-      or as a peer to peer alternative to Dropbox.
-    '';
-    homepage = "https://brig.readthedocs.io";
-    changelog = "https://github.com/sahib/brig/releases/tag/${finalAttrs.src.rev}";
-    license = lib.licenses.agpl3Only;
-    maintainers = [ ];
-    mainProgram = "brig";
-  };
-})
