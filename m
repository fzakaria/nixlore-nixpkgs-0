From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdmap: missing non-obvious runtime dependencies on GSettings
Date: Tue, 06 Jan 2026 08:27:20 +0000
Message-ID: <476512.c3713672059@nixpkgs.nixlore.dev>
In-Reply-To: <476512@nixpkgs.nixlore.dev>
References: <476512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476512#issuecomment-3713672059
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to reproduce on my NixOS/GNOME system, but I think this patch should fix it:

```patch
diff --git a/pkgs/by-name/gd/gdmap/package.nix b/pkgs/by-name/gd/gdmap/package.nix
index 37e26d4f4ada..b021bbf3bd02 100644
--- a/pkgs/by-name/gd/gdmap/package.nix
+++ b/pkgs/by-name/gd/gdmap/package.nix
@@ -9,6 +9,7 @@
   pkg-config,
   libxml2,
   gettext,
+  wrapGAppsHook3,
 }:
 
 stdenv.mkDerivation {
@@ -26,6 +27,7 @@ stdenv.mkDerivation {
     meson
     ninja
     pkg-config
+    wrapGAppsHook3
   ];
   buildInputs = [
     gtk3
```

Can you test it?
