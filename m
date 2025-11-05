From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Wed, 05 Nov 2025 11:48:38 +0000
Message-ID: <458083.rc2494131731@nixpkgs.nixlore.dev>
In-Reply-To: <458083.rc2493185807@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev> <458083.rc2493185807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#discussion_r2494131731
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
> @@ -1,70 +1,262 @@
> [...]
> +
> +    # Create command-line wrapper script
> +    mkdir -p $out/bin
> +    cat > $out/bin/tuxguitar <<EOF
> +    #!/bin/sh
> +    exec "$out/Applications/TuxGuitar.app/Contents/MacOS/tuxguitar.sh" "\$@"
> +    EOF
> +    chmod +x $out/bin/tuxguitar

```

❯ nix run .#tuxguitar                                                    
warning: Git tree '/Users/user/Documents/nixpkgs' is dirty
Error: Could not find or load main class app.tuxguitar.app.TGMainSingleton
Caused by: java.lang.ClassNotFoundException: app.tuxguitar.app.TGMainSingleton
```
```patch

❯ git diff
diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
index a16090c61e6e..ba44a6e0cda1 100644
--- a/pkgs/by-name/tu/tuxguitar/package.nix
+++ b/pkgs/by-name/tu/tuxguitar/package.nix
@@ -112,13 +112,8 @@ stdenv.mkDerivation (finalAttrs: {
     # Ensure the main executable has execute permissions
     chmod +x $out/Applications/TuxGuitar.app/Contents/MacOS/tuxguitar.sh
 
-    # Create command-line wrapper script
     mkdir -p $out/bin
-    cat > $out/bin/tuxguitar <<EOF
-    #!/bin/sh
-    exec "$out/Applications/TuxGuitar.app/Contents/MacOS/tuxguitar.sh" "\$@"
-    EOF
-    chmod +x $out/bin/tuxguitar
+    ln -s $out/Applications/TuxGuitar.app/Contents/MacOS/tuxguitar.sh $out/bin/tuxguitar
   ''
   # Linux: Install traditional layout
   + lib.optionalString stdenv.hostPlatform.isLinux ''
```
symlink doesn't work  for some reason
