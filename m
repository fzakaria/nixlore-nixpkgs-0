From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localsend: Font rendering broken on aarch64 machines, may affect all flutter apps
Date: Tue, 13 Oct 2026 05:09:34 +0000
Message-ID: <573374.c6138707158@nixpkgs.nixlore.dev>
In-Reply-To: <573374@nixpkgs.nixlore.dev>
References: <573374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573374#issuecomment-6138707158
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 3\. Is this related to aarch64? It works on my x86_64 system.

Yes, this is only happening on `aarch64-linux`. There seems to be a difference in the Flutter engine about font handling which causes this and depends on the path `/usr/share/fonts` to be present.

My x86_64-linux machines are all fine, they respect the fontconfig configuration files.

Maybe a useful detail, I got the insight after the following attempts to examine the binaries on x86_64 vs aarch64 via LLM based tooling:
```
  ENG=$(find /nix/store/*localsend*/ -name libflutter_linux_gtk.so | head -1)

  # undefined fontconfig symbols: nonzero = engine built WITH fontconfig
  nix shell nixpkgs#elfutils --command eu-readelf --dyn-syms "$ENG" \
    | grep UNDEF | grep -cE '\bFc[A-Z]'

  nm works equally well, it just needs nix shell, not nix run:

  nix shell nixpkgs#binutils --command nm -D --undefined-only "$ENG" | grep -cE ' Fc[A-Z]'

  The corroborating check, which is what actually named the hardcoded path:

  grep -aoE '/usr/(share|local/share)/fonts[a-zA-Z/._-]*' "$ENG" | sort -u
  grep -ac 'fontconfig' "$ENG"

  On aarch64 that prints /usr/share/fonts/ and 0; on x86_64, nothing and 2.

  To run the whole comparison on any Flutter app:

  for ENG in <engine-a> <engine-b>; do
    echo "== $ENG"
    echo -n "  UNDEF Fc*: "
    nix shell nixpkgs#elfutils --command eu-readelf --dyn-syms "$ENG" \
      | grep UNDEF | grep -cE '\bFc[A-Z]'
    echo -n "  hardcoded font dir: "
    grep -aoE '/usr/share/fonts[a-zA-Z/._-]*' "$ENG" | sort -u | tr '\n' ' '; echo
  done
```
The conclusion was that the x86_64 version has fontconfig compiled in and the aarch64 version does not, and then falls back to the hardcoded path `/usr/share/fonts` which does usually not exist on NixOS. I am not fully sure though if the conclusion is really correct. The workaround from the description does make it work on my aarch64 systems though.
