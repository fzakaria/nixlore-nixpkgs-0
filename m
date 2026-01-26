From: "xanth" <xanth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift on darwin
Date: Mon, 26 Jan 2026 04:33:00 +0000
Message-ID: <483584.c3797863218@nixpkgs.nixlore.dev>
In-Reply-To: <483584@nixpkgs.nixlore.dev>
References: <483584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483584#issuecomment-3797863218
X-GitHub-Login: xanth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @samestep pinning to that fixed the issue:

```
diff --git a/flake.nix b/flake.nix
index aa377c1..af80d74 100644
--- a/flake.nix
+++ b/flake.nix
@@ -2,7 +2,7 @@
   description = "Xanth nix-darwin system flake";

   inputs = {
-    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
+    nixpkgs.url = "github:NixOS/nixpkgs/70801e06d9730c4f1704fbd3bbf5b8e11c03a2a7";
     nix-darwin = {
       url = "github:nix-darwin/nix-darwin/master";
       inputs.nixpkgs.follows = "nixpkgs";
```
