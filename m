From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monolith: 2.10.1 -> 2.12.0
Date: Fri, 06 Nov 2026 22:47:16 +0000
Message-ID: <581538.c6697717781@nixpkgs.nixlore.dev>
In-Reply-To: <581538@nixpkgs.nixlore.dev>
References: <581538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581538#issuecomment-6697717781
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One last thing, I tried to build this on darwin and the tests fail without this:
```patch
diff --git a/pkgs/by-name/mo/monolith/package.nix b/pkgs/by-name/mo/monolith/package.nix
index a03853e9cf54..a9980be4ec54 100644
--- a/pkgs/by-name/mo/monolith/package.nix
+++ b/pkgs/by-name/mo/monolith/package.nix
@@ -33,6 +33,8 @@ rustPlatform.buildRustPackage (finalAttrs: {

   nativeCheckInputs = [ cacert ];

+  __darwinAllowLocalNetworking = true;
+
   passthru.updateScript = nix-update-script { };

   meta = {
```
Could you add this as well please?
