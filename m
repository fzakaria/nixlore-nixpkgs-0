From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: 144.0 crashes on page load in `nsPNGEncoder::ConvertHostARGBRow` when favicons are enabled when official Homebrew builds unaffected on macOS 26 aarch64-darwin
Date: Tue, 28 Oct 2025 00:17:13 +0000
Message-ID: <453372.c3453901016@nixpkgs.nixlore.dev>
In-Reply-To: <453372@nixpkgs.nixlore.dev>
References: <453372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453372#issuecomment-3453901016
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can independently confirm that the following patch was the culprit:
```
commit cabe58b6d6921a523307426616f6cd5c94d65079
Author: Tristan Ross <tristan.ross@midstall.com>
Date:   Fri May 16 15:08:18 2025 -0700

    llvmPackages: llvmPackages_19 -> llvmPackages_21

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 097b22ce5688..f37ce936293f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5363,7 +5363,7 @@ with pkgs;
   libllvm = llvmPackages.libllvm;
   llvm-manpages = llvmPackages.llvm-manpages;
 
-  llvmPackages = llvmPackages_19;
+  llvmPackages = llvmPackages_21;
 
   inherit
     (rec {
```
