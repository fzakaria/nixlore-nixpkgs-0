From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] nodejs_24: 24.7.0 -> 24.8.0
Date: Sun, 14 Sep 2025 12:23:57 +0000
Message-ID: <442887.c3289500100@nixpkgs.nixlore.dev>
In-Reply-To: <442887@nixpkgs.nixlore.dev>
References: <442887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442887#issuecomment-3289500100
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have permission to push to the branch, but we should apply the following patch on it:

```diff
diff --git a/pkgs/development/web/nodejs/v24.nix b/pkgs/development/web/nodejs/v24.nix
index c09e11164d2e..e3211a8046b7 100644
--- a/pkgs/development/web/nodejs/v24.nix
+++ b/pkgs/development/web/nodejs/v24.nix
@@ -55,7 +55,8 @@ buildNodejs {
       # to adapt our patch to this newer version, see https://github.com/NixOS/nixpkgs/pull/434742.
       (fetchpatch2 {
         url = "https://github.com/nodejs/node/commit/886e4b3b534a9f3ad2facbc99097419e06615900.patch?full_index=1";
-        hash = "sha256-HFTabl92NPkBwXD0mUGDN+Gzabyi+Ph0kL0FEHHknbk=";
+        hash = "sha256-dg/wVkD3iFS7RNjmvMDGw+ONScEjynlkRXqVxdF45TM=";
+        includes = [ "tools/gyp/pylib/gyp/xcode_emulation.py" ];
         revert = true;
       })
       ./bypass-darwin-xcrun-node16.patch

```

The reason that wasn't necessary on unstable is that our local GYP patches have been adapted, however since that caused some hydra failures on staging-next, I'm hesitant to backport them.
