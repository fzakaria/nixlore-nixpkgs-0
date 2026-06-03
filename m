From: "marcelmanz" <marcelmanz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] brave,brave-beta,brave-nightly,brave-origin-beta,brave-origin-nightly: share builder, init 1.90.114, 1.91.111, 1.91.110, 1.91.111
Date: Wed, 03 Jun 2026 17:30:43 +0000
Message-ID: <513143.c4615071450@nixpkgs.nixlore.dev>
In-Reply-To: <513143@nixpkgs.nixlore.dev>
References: <513143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513143#issuecomment-4615071450
X-GitHub-Login: marcelmanz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Dreaming-Codes I tried building `brave-origin-beta` and `brave-origin-nightly` in `x86_64-linux` and the `noBrokenSymlinks` fixup phase fails:

```
ERROR: noBrokenSymlinks: the symlink .../share/icons/hicolor/16x16/apps/brave-origin-beta.png points to a missing target: .../opt/brave.com/brave-origin-beta/product_logo_16.png
ERROR: noBrokenSymlinks: found 7 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks
```

I think the assumption commented about `iconsCarryChannelSuffix` in `make-brave.nix` is not true anymore:
```diff
diff --git a/pkgs/applications/networking/browsers/brave/make-brave.nix b/pkgs/applications/networking/browsers/brave/make-brave.nix
--- a/pkgs/applications/networking/browsers/brave/make-brave.nix
+++ b/pkgs/applications/networking/browsers/brave/make-brave.nix
@@ -129,9 +129,9 @@
       appIdStem = "com.brave.Origin";
       darwinStem = "Brave Origin";
       changelogFile = "CHANGELOG_DESKTOP_ORIGIN.md";
-      # origin keeps icons un-suffixed, because the parent directory already
-      # encodes the channel.
-      iconsCarryChannelSuffix = false;
+      # origin debs ship icons with the channel suffix in the filename, same
+      # as the browser flavor.
+      iconsCarryChannelSuffix = true;
       homepages = {
         beta = "https://brave.com/origin/download-beta/";
         nightly = "https://brave.com/origin/download-nightly/";

```
