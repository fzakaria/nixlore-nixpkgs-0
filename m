From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zcode: init at 3.10.1
Date: Fri, 18 Sep 2026 04:24:46 +0000
Message-ID: <557501.rc4043791881@nixpkgs.nixlore.dev>
In-Reply-To: <557501.patch.ce0fadd31bee@nixpkgs.nixlore.dev>
References: <557501@nixpkgs.nixlore.dev> <557501.patch.ce0fadd31bee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557501#discussion_r4043791881
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zc/zcode/package.nix b/pkgs/by-name/zc/zcode/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-wayland-ime=true --wayland-text-input-version=3}}"
> +
> +    substituteInPlace $out/share/applications/zcode.desktop \
> +      --replace-fail 'Exec=/opt/ZCode/zcode' 'Exec=zcode'
> +
> +    install -d $out/share/licenses/zcode
> +    ln -s $out/lib/zcode/LICENSE.electron.txt $out/share/licenses/zcode/LICENSE.electron.txt
> +    ln -s $out/lib/zcode/LICENSES.chromium.html $out/share/licenses/zcode/LICENSES.chromium.html

I don't think we need to install license files.  Instead, you can add their license identifiers to `meta.license` (as a list).
