From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {libmamba,mamba-cpp}: 2.1.1 -> 2.3.0
Date: Sat, 26 Jul 2025 15:32:50 +0000
Message-ID: <428612.c3122047191@nixpkgs.nixlore.dev>
In-Reply-To: <428612@nixpkgs.nixlore.dev>
References: <428612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428612#issuecomment-3122047191
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are still errors, the default `fmt` library in nixpkgs is 10 while libmamba needs 11. You need to change the input from `fmt` to `fmt_11` to fix this:

```diff
diff --git a/pkgs/by-name/li/libmamba/package.nix b/pkgs/by-name/li/libmamba/package.nix
index c13d6eea83f4..e2e360d7ca3b 100644
--- a/pkgs/by-name/li/libmamba/package.nix
+++ b/pkgs/by-name/li/libmamba/package.nix
@@ -3,7 +3,7 @@
   lib,
   stdenv,
   cmake,
-  fmt,
+  fmt_11,
   spdlog,
   tl-expected,
   nlohmann_json,
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    fmt
+    fmt_11
     spdlog
     tl-expected
     nlohmann_json
```
