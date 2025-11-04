From: "treyfortmuller" <treyfortmuller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bambu-studio: crash when login to bambu lab cloud
Date: Tue, 04 Nov 2025 04:15:03 +0000
Message-ID: <440951.c3483683103@nixpkgs.nixlore.dev>
In-Reply-To: <440951@nixpkgs.nixlore.dev>
References: <440951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440951#issuecomment-3483683103
X-GitHub-Login: treyfortmuller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks to [@itwasonlyabug](https://github.com/itwasonlyabug) ! I've not done anything revolutionary here, but will share for ease. This is updated to get the latest version, with support for the new P2S printer. Note I haven't changed anything substantial.
> 
> I've used it for about 10 minutes, done some design and slicing, and initiated a print and had the camera running - all worked well.
> 
> ```
> self: super: {
>   bambu-studio = super.appimageTools.wrapType2 rec {
>     name = "BambuStudio";
>     pname = "bambu-studio";
>     version = "02.03.00.70";
>     ubuntu_version = "24.04_PR-8184";
>     
>     src = super.fetchurl {
>       url = "https://github.com/bambulab/BambuStudio/releases/download/v${version}/Bambu_Studio_ubuntu-${ubuntu_version}.AppImage";
>       sha256 = "sha256:60ef861e204e7d6da518619bd7b7c5ab2ae2a1bd9a5fb79d10b7c4495f73b172";
>     };
>   
>     profile = ''
>       export SSL_CERT_FILE="${super.cacert}/etc/ssl/certs/ca-bundle.crt"
>       export GIO_MODULE_DIR="${super.glib-networking}/lib/gio/modules/"
>     '';
>     
>     extraPkgs = pkgs: with pkgs; [
>       cacert
>       glib
>       glib-networking
>       gst_all_1.gst-plugins-bad
>       gst_all_1.gst-plugins-base
>       gst_all_1.gst-plugins-good
>       webkitgtk_4_1
>     ];
>   };
> }
> ```

I'm using this version as well. Early in my testing but no issues so far. The appimage build seems a lot easier to maintain than the `package.nix` as it exists in upstream right now with its multiple patches. Any downsides to this? If not I'll throw a PR up to unstable.
