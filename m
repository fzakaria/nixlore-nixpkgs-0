From: "azerbe" <azerbe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bambu-studio: crash when login to bambu lab cloud
Date: Thu, 25 Sep 2025 06:49:36 +0000
Message-ID: <440951.c3332428730@nixpkgs.nixlore.dev>
In-Reply-To: <440951@nixpkgs.nixlore.dev>
References: <440951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440951#issuecomment-3332428730
X-GitHub-Login: azerbe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hey folks, I managed to solve this for myself. I made an Overlay with the AppImage build, but I am certain that there is a better approach - e.g. to patch the base package :) After some debugging I saw that every networking-related thing made it crash - login to the cloud, LAN mode connection to the printer and etc. After some debugging, I saw that the `webkitgtk_4.1` is necessary and the `glib-networking`. I am not sure about the GST packages (got them from some forum), but they did decrease the amount of errors in the console.
> > So now I can login in Bambu Studio + Makerworld, and also LAN connectivity to my printer works.
> > If someone can test further which of these packages is needed to make the base package work, that would be great!
> > ```
> > /etc/nixos/overlays/bambu.nix
> > self: super: {
> >   bambu-studio = super.appimageTools.wrapType2 rec {
> >     name = "BambuStudio";
> >     pname = "bambu-studio";
> >     version = "02.02.02.56";
> >     ubuntu_version = "24.04_PR-8184";
> >     
> >     src = super.fetchurl {
> >       url = "https://github.com/bambulab/BambuStudio/releases/download/v${version}/Bambu_Studio_ubuntu-${ubuntu_version}.AppImage";
> >       sha256 = "sha256-ziipEMz58lG/+uxubCd53c6BjJ9W3doJ9/Z8VJp+Za4=";
> >     };
> >   
> >     profile = ''
> >       export SSL_CERT_FILE="${super.cacert}/etc/ssl/certs/ca-bundle.crt"
> >       export GIO_MODULE_DIR="${super.glib-networking}/lib/gio/modules/"
> >     '';
> >     
> >     extraPkgs = pkgs: with pkgs; [
> >       cacert
> >       glib
> >       glib-networking
> >       gst_all_1.gst-plugins-bad
> >       gst_all_1.gst-plugins-base
> >       gst_all_1.gst-plugins-good
> >       webkitgtk_4_1
> >     ];
> >   };
> > }
> > ```
> 
> That is an interesting solution. Maybe we shall change the official package to use the AppImage instead of building it from scratch then.

Works fine for me! Thanks :)

Otherwise +1 for the issue.
