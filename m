From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] pkgs/build-support: performance improvements for key fetchers
Date: Tue, 17 Nov 2026 03:03:22 +0000
Message-ID: <589252.rc4594745986@nixpkgs.nixlore.dev>
In-Reply-To: <589252.patch.97944256b761@nixpkgs.nixlore.dev>
References: <589252@nixpkgs.nixlore.dev> <589252.patch.97944256b761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589252#discussion_r4594745986
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix

c9fbb4ded617e63ee729665fdce327403ccf312a - the code before this passed `finalAttrs: etc` to fetchzip, so `url`, `rev` and `name` followed an overridden `tag`/`rev`. In this commit they're computed from the original arguments, so overriding them via `overrideAttrs` is silently ignored.

sketch of test cases

```diff
--- a/pkgs/build-support/fetchgithub/tests.nix
+++ b/pkgs/build-support/fetchgithub/tests.nix
@@ -135,4 +135,29 @@
     rootDir = "misc/systemd";
     hash = "sha256-UhxHk4SrXYq7ZDMtXLig5SigpbITrVgkpFTmryuvpcM=";
   };
+
+  # `overrideAttrs` on `tag` must reach the fetchzip URL.
+  # The original tag doesn't exist, so this **only** builds if the override is respected.
+  overrideAttrs-tag =
+    testers.invalidateFetcherByDrvHash (args: (fetchFromGitHub args).overrideAttrs { tag = "2.3.15"; })
+      {
+        name = "fetchFromGitHub-overrideAttrs-tag";
+        owner = "NixOS";
+        repo = "nix";
+        tag = "this-tag-does-not-exist";
+        hash = "sha256-7DszvbCNTjpzGRmpIVAWXk20P0/XTrWZ79KSOGLrUWY=";
+      };
+
+  # `overrideAttrs` on `rev` must reach the fetchzip URL.
+  # The original rev doesn't exist, so this **only** builds if the override is respected.
+  overrideAttrs-rev =
+    testers.invalidateFetcherByDrvHash
+      (args: (fetchFromGitHub args).overrideAttrs { rev = "9d9dbe6ed05854e03811c361a3380e09183f4f4a"; })
+      {
+        name = "fetchFromGitHub-overrideAttrs-rev";
+        owner = "NixOS";
+        repo = "nix";
+        rev = "0000000000000000000000000000000000000000";
+        hash = "sha256-7DszvbCNTjpzGRmpIVAWXk20P0/XTrWZ79KSOGLrUWY=";
+      };
 }
```

I recall disliking this complexity in the original PR from @ShamrockLee but being unable to come up with something better. 😶
