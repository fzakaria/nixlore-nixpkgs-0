From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perfetto: build with '-std=c++20'
Date: Wed, 30 Sep 2026 15:25:15 +0000
Message-ID: <568675.r5368385957@nixpkgs.nixlore.dev>
In-Reply-To: <568675@nixpkgs.nixlore.dev>
References: <568675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568675#pullrequestreview-5368385957
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This does not propagate to the SDK build, which is also failing. I've found the following diff works better:

```diff
diff --git a/pkgs/by-name/pe/perfetto/package.nix b/pkgs/by-name/pe/perfetto/package.nix
index aa82a2789216..59f26d555ebf 100644
--- a/pkgs/by-name/pe/perfetto/package.nix
+++ b/pkgs/by-name/pe/perfetto/package.nix
@@ -80,6 +80,7 @@ let
   toGnFlags = lib.mapAttrsToList (name: value: "${name}=${toGnValue value}");
 
   commonGnFlags = {
+    extra_cxxflags = "-std=c++20";
     is_debug = false;
     is_system_compiler = true;
     is_clang = stdenv.cc.isClang;
```
