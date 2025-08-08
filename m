From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbao: 2.3.1 -> 2.3.2
Date: Fri, 08 Aug 2025 14:02:03 +0000
Message-ID: <431937.r3100949135@nixpkgs.nixlore.dev>
In-Reply-To: <431937@nixpkgs.nixlore.dev>
References: <431937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431937#pullrequestreview-3100949135
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

https://github.com/openbao/openbao/releases/tag/v2.3.2 contains multiple security fixes. We should not wait for #431615 to reach `master`. It isn't even part of `staging-next` yet.

Please temporarily revert the go min ver bump instead:

```diff
diff --git a/pkgs/by-name/op/openbao/package.nix b/pkgs/by-name/op/openbao/package.nix
index 86a665899549..836848227e49 100644
--- a/pkgs/by-name/op/openbao/package.nix
+++ b/pkgs/by-name/op/openbao/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch2,
   buildGoModule,
   installShellFiles,
   versionCheckHook,
@@ -27,6 +28,17 @@ buildGoModule (finalAttrs: {
 
   proxyVendor = true;
 
+  patches = [
+    (fetchpatch2 {
+      # Temporarily revert upstream raising the min go version to 1.24.6
+      # until that go version lands from staging in master.
+      name = "revert-Bump-to-Go-1.24.6.patch";
+      url = "https://github.com/openbao/openbao/commit/85504045ecf2d343b74be2c1cda6c2c0b0d6acff.patch?full_index=1";
+      revert = true;
+      hash = "sha256-tXSnnqrNxgnJ2ya4HjLSh4e+6hdyPgKRsFsmkMNfNRU=";
+    })
+  ];
+
   subPackages = [ "." ];
 
   tags = lib.optional withHsm "hsm" ++ lib.optional withUi "ui";
```

Edit: Please also amend your commit message to include a link to the release notes, https://github.com/openbao/openbao/releases/tag/v2.3.2, as per https://github.com/NixOS/nixpkgs/blob/5f2011ddfa2f7d8038664955bad17581b6b609aa/pkgs/README.md#commit-conventions
