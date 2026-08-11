From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: Remove Archived GNOME Projects
Date: Tue, 11 Aug 2026 07:14:09 +0000
Message-ID: <551373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551373
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GNOME's Gitlab has a lot of [archived](https://gitlab.gnome.org/groups/Archive/-/inactive) repositories, a lot of which are unmaintained/abandoned for a long time.

As a logical follow-up to the [GTK 2 removal](https://github.com/NixOS/nixpkgs/issues/410814) and the [gnome2 drop](https://github.com/NixOS/nixpkgs/pull/544888), we should remove all of these from nixpkgs.

I have begun preparing a big "nuclear" branch where I removed all of them and are slowly working through dependents, but any smaller PR to deal with individual packages welcome!

**Note:** The end goal is not necessarily to get rid of ALL of these packages, but to get an overview and understanding of which ones we can / should / shouldn't remove and ideally find maintainers for the ones we do want to keep.

We should ideally mark all packages removed where we are not 100% sure it's unused with `lib.warnOnInstantiate` for at least one stable cycle.

# List of packages to remove
*This is potentially incomplete, there are A LOT of repos, and the packages below are the ones I could easily identify in nixpkgs.*

* [ ] `byzanz`
* [ ] `caribou`
* [ ] `cheese`
* [ ] `clutter`
* [ ] `clutter-gst`
* [ ] `clutter-gtk`
* [ ] `cogl`
* [ ] `devhelp`
* [ ] `gdk-pixbuf-xlib`
* [ ] `gdl`
* [ ] `glade`
* [ ] `gnet`
* [ ] `gnome-common`
* [ ] `gnome-doc-utils`
* [X] `gnome-nettool`: https://github.com/NixOS/nixpkgs/pull/551530
* [x] `gnome-photos`: https://github.com/NixOS/nixpkgs/pull/557131
* [ ] `gnome-screenshot`
* [ ] `gnome-themes-extra`
* [ ] `gnome-video-effects`
* [X] `goocanvas_1`: #551334
* [ ] `goocanvas_2`
* [ ] `goocanvas_3`
* [ ] `goocanvasmm2`
* [ ] `gtkglext`
* [ ] `gtkhtml`
* [X] `gtkimageview`: #551235
* [ ] `libcryptui`
* [ ] `libdazzle`
* [ ] `libgdamm` https://github.com/NixOS/nixpkgs/pull/578352
* [ ] `libgnome-keyring`
* [ ] `libgnomekbd`
* [ ] `libunique`
* [ ] `mousetweaks`
* [ ] `nemiver`
* [ ] `pan`
* [ ] `pinpoint`
* [ ] `polkit_gnome`
* [ ] `retro-gtk`

# List of affected packages
*This list is FAR from complete. I will add more entries over the next days.*

* [ ] `akira-unstable` (`goocanvas_3`)
* [ ] `almanah` (`libcryptui`)
* [ ] `anydesk` (`polkit_gnome`, can probably just be removed from inputs)
* [ ] `bamf` (`gnome-common`)
* [ ] `bellepoule` (`goocanvas_2`)
* [ ] `beyond-identity` (`polkit_gnome`, can probably just be removed from inputs)
* [ ] `budgie-control-center` (`libgnomekbd`)
  - Will be fixed with the next release: https://github.com/BuddiesOfBudgie/budgie-control-center/pull/123 - @bobby285271 @getchoo
* [ ] `buzztrax` (`clutter-gtk`)
* [ ] `cinnamon` (`libgnomekbd`)
  - Fixed on master: https://github.com/linuxmint/cinnamon/commit/467c8d3e03405304442f2961ed1dbe2faaa29481
* [ ] `cinnamon-screensaver` (`libgnomekbd`, `caribou`)
  - Seems to be the only user of caribou, and its use is optional (only for virtual keyboard), see #545113
* [ ] `dasher` (`gnome-doc-utils`)
* [ ] `elementary-calendar` (`clutter`)
* [ ] `elementary-tasks` (`clutter-gtk`)
* [ ] `everforest-gtk-theme` (`gnome-themes-extra`)
* [ ] `factor-lang-0_99, factor-lang-0_100, factor-lang-0_101, factor-lang` (`gtkglext`)
* [ ] `geeqie` (`clutter-gtk`)
* [ ] `gimp` (`gnome-themes-extra`; seems to be for gimp2 actually?)
* [ ] `gitg` (`libdazzle`)
* [ ] `gitkraken` (`libgnome-keyring`)
* [ ] `gnome-inform7` (`goocanvas_2`)
* [ ] `gnome-kra-ora-thumbnailer` (`gnome-common`)
* [X] `gnome-settings-daemon` (`libgnomekbd`): #549502
* [ ] `gnome-settings-daemon48` (`libgnomekbd`)
* [ ] `gnunet-gtk` (`glade`)
* [ ] `gpx-viewer` (`gdl`)
* [ ] `gthumb` (`clutter-gtk`)
  - 4.0 rewrite is using GTK4 and vala, and will not depend on Clutter: https://gitlab.gnome.org/GNOME/gthumb/-/work_items/246
* [ ] `gtksheet` (`glade`)
* [ ] `gwe` (`libdazzle`)
* [ ] `gweled` (`clutter`, `clutter-gtk`)
* [ ] `gwyddion` (`gtkglext`, `libunique`)
* [ ] `icewm` (`gdk-pixbuf-xlib`)
* [ ] `keybinder` (`gnome-common`)
* [ ] `keybinder3` (`gnome-common`)
* [ ] `komorebi` (`clutter-gtk`, `clutter-gst`)
* [ ] `libchamplain_libsoup3` (`clutter-gtk`)
* [ ] `libhandy` (`glade`)
* [ ] `liblangtag` (`gnome-common`)
* [ ] `libskk` (`gnome-common`)
* [ ] `lightdm-slick-greeter` (`libgnomekbd`; unused input)
* [ ] `lxpanel` (`gdk-pixbuf-xlib`)
* [ ] `muffin` (`gdk-pixbuf-xlib`)
* [ ] `nemo-preview` (`clutter-gtk`, `clutter-gst`; https://github.com/linuxmint/nemo-extensions/issues/521)
* [ ] `nemo-seahorse` (`libcryptui`)
* [ ] `notify-osd` (`gnome-common`)
* [ ] `ocrfeeder` (`goocanvas_2`)
* [ ] `onboard` (`mousetweaks`)
* [ ] `open-vm-tools` (`gdk-pixbuf-xlib`)
* [ ] `orchis-theme` (`gnome-themes-extra`)
* [ ] `osm-gps-map` (`gnome-common`)
* [ ] Pantheon plugins(?) `switchboard-plug-keyboard`, `wingpanel-indicators` (`libgnomekbd`)
* [ ] `plank` (`gnome-common`)
* [ ] `python3Packages.goocalendar` (`goocanvas_2`)
* [ ] `retroshare` (`libgnome-keyring`)
* [ ] `scantpaper` (`goocanvas_2`)
* [ ] `solfege` (`gnome-doc-utils`)
* [X] `soundtracker` (`goocanvas_1`) #551334
* [ ] `tests.pkg-config.defaultPkgConfigPackages.gnome-keyring-1` (`libgnome-keyring`)
* [ ] `tryton` (`goocanvas_2`)
* [ ] `xapp` (`libgnomekbd`; https://github.com/linuxmint/xapp/issues/206)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/551373
