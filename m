From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: Fix signing on Darwin
Date: Thu, 23 Apr 2026 16:39:51 +0000
Message-ID: <507139.c4306158249@nixpkgs.nixlore.dev>
In-Reply-To: <507139@nixpkgs.nixlore.dev>
References: <507139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507139#issuecomment-4306158249
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only thing that worked for me all the way through to inference was `/usr/bin/codesign --force --deep --sign - "$out/Applications/LM Studio.app"`

I had a go using `rcodesign` (the rust rewrite of codesign), ended up getting LM Studio to start with the block below, but Inference runtime extensions from the Home folder failed to load; interesting but not useful. :\
```nix
{
  stdenv,
  fetchurl,
  undmg,
  rcodesign,
  meta,
  pname,
  version,
  url,
  hash,
  passthru,
}:
stdenv.mkDerivation {
  inherit meta pname version;

  src = fetchurl {
    inherit url hash;
  };

  nativeBuildInputs = [
    undmg
    rcodesign
  ];

  sourceRoot = ".";

  installPhase = ''
    runHook preInstall
    mkdir -p $out/Applications
    cp -r *.app $out/Applications

    # Bypass the /Applications path check in the main index.js
    # LM Studio verifies the app is running from /Applications and shows an
    # error dialog + refuses to auto-update if not. Replace the '/Applications'
    # string literal with '/' so that any absolute path (e.g. /nix/store/...)
    # passes the startsWith check. This works across obfuscated versions because
    # the literal string '/Applications' is stable even when variable names change.
    local indexJs="$out/Applications/LM Studio.app/Contents/Resources/app/.webpack/main/index.js"
    substituteInPlace "$indexJs" --replace-quiet "'/Applications'" "'/'"

    # Re-sign the app bundle after patching, otherwise macOS reports it as damaged
    local appBundle="$out/Applications/LM Studio.app"

    # Create the entitlements file
    cat <<EOF > entitlements.plist
    <?xml version="1.0" encoding="UTF-8"?>
    <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
    <plist version="1.0"><dict>
      <key>com.apple.security.cs.allow-jit</key><true/>
      <key>com.apple.security.cs.allow-unsigned-executable-memory</key><true/>
      <key>com.apple.security.cs.disable-library-validation</key><true/>

      <!-- Allows the app to execute scripts and loaded child processes -->
      <key>com.apple.security.cs.allow-relative-library-loads</key><true/>
      <!-- Allows loading arbitrary downloaded binary files like extensions -->
      <key>com.apple.security.cs.disable-executable-page-protection</key><true/>
      <!-- Prevents restricting the app purely to its sandbox or predefined paths -->
      <key>com.apple.security.app-sandbox</key><false/>
    </dict></plist>
    EOF

    # Mass-sign all binaries to neutralize different Team IDs
    echo "Resigning all binaries and frameworks inside the bundle..."
    find "$appBundle" -type f | while read -r file; do
      if file "$file" | grep -q "Mach-O"; then
         rcodesign sign --entitlements-xml-file entitlements.plist "$file"
      fi
    done

    # rcodesign sign --verbose "$out/Applications/LM Studio.app"

    runHook postInstall
  '';

  # LM Studio ships Scripts inside the App Bundle, which may be messed up by standard fixups
  dontFixup = true;

  # undmg doesn't support APFS and 7zz does break the xattr. Took that approach from https://github.com/NixOS/nixpkgs/blob/a3c6ed7ad2649c1a55ffd94f7747e3176053b833/pkgs/by-name/in/insomnia/package.nix#L52
  unpackCmd = ''
    echo "Creating temp directory"
    mnt=$(TMPDIR=/tmp mktemp -d -t nix-XXXXXXXXXX)
    function finish {
      echo "Ejecting temp directory"
      /usr/bin/hdiutil detach $mnt -force
      rm -rf $mnt
    }
    # Detach volume when receiving SIG "0"
    trap finish EXIT
    # Mount DMG file
    echo "Mounting DMG file into \"$mnt\""
    /usr/bin/hdiutil attach -nobrowse -mountpoint $mnt $curSrc
    # Copy content to local dir for later use
    echo 'Copying extracted content into "sourceRoot"'
    cp -a $mnt/LM\ Studio.app $PWD/
  '';

  inherit passthru;
}
```
