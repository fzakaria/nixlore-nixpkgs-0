From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: 2026.2.1 -> 2026.3.1
Date: Mon, 18 May 2026 01:53:55 +0000
Message-ID: <516143.c4473516202@nixpkgs.nixlore.dev>
In-Reply-To: <516143@nixpkgs.nixlore.dev>
References: <516143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516143#issuecomment-4473516202
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this diff because off https://redirect.github.com/bitwarden/clients/pull/20424, but that test seems to be just broken, maybe we compile things slightly different or the panic is handled slightly different because we do not use a rustup rustc shown by the debug feature which we should enable. The message is probably in there I am guessing.

```diff
diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
index f21f208ddb35..1b152e776a28 100644
--- a/pkgs/by-name/bi/bitwarden-desktop/package.nix
+++ b/pkgs/by-name/bi/bitwarden-desktop/package.nix
@@ -5,10 +5,12 @@
   copyDesktopItems,
   dart-sass,
   darwin,
+  dbus,
   electron_39,
   fetchFromGitHub,
   gnome-keyring,
   jq,
+  libredirect,
   llvmPackages_18,
   makeDesktopItem,
   makeWrapper,
@@ -162,7 +164,9 @@
   doCheck = !stdenv.hostPlatform.isDarwin;
 
   nativeCheckInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    dbus
     (gnome-keyring.override { useWrappedDaemon = false; })
+    libredirect.hook
   ];
 
   checkFlags = [
@@ -175,7 +179,12 @@
   preCheck = ''
     pushd ${cargoRoot}
     cargoCheckType=release
-    HOME=$(mktemp -d)
+    mkdir -p ~/.cache
+    mkdir -p ~/.local/share/keyrings
+    export NIX_REDIRECTS=/etc/machine-id=$(realpath machine-id)
+    echo "12345678901234567890123456789012" > machine-id
+    eval "$(printf '\n' | gnome-keyring-daemon --unlock)"
+    eval "$(printf '\n' | gnome-keyring-daemon --start)"
   '';
 
   postCheck = ''
```
