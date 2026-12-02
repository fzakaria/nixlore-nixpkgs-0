From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omp: 19.4.0 -> 19.4.1
Date: Wed, 02 Dec 2026 11:43:56 +0000
Message-ID: <596386.rc4768992601@nixpkgs.nixlore.dev>
In-Reply-To: <596386.patch.0f59c277e3b2@nixpkgs.nixlore.dev>
References: <596386@nixpkgs.nixlore.dev> <596386.patch.0f59c277e3b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596386#discussion_r4768992601
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix

```suggestion
      inherit (stdenv.hostPlatform) node;
    in
    "pi_natives.${node.platform}-${node.arch}.node";
```

---

**Edit**: Okay given that the GitHub UI for suggestion is braindead, here is the patch instead:

```patch
--- a/pkgs/by-name/om/omp/package.nix
+++ b/pkgs/by-name/om/omp/package.nix
@@ -26,10 +26,9 @@
 }:
 let
   addonName =
     let
-      inherit (stdenv.hostPlatform) node isx86_64;
-      arch = if isx86_64 then "x64-baseline" else node.arch;
+      inherit (stdenv.hostPlatform) node;
     in
-    "pi_natives.${node.platform}-${arch}.node";
+    "pi_natives.${node.platform}-${node.arch}.node";
 in
 stdenv.mkDerivation (finalAttrs: {
```

**Edit 2**: replaced by https://github.com/NixOS/nixpkgs/pull/596386#discussion_r4769030259
