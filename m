From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] p7zip: adjust to symlink to _7zz
Date: Thu, 14 Aug 2025 20:48:50 +0000
Message-ID: <433137.c3189833933@nixpkgs.nixlore.dev>
In-Reply-To: <433137@nixpkgs.nixlore.dev>
References: <433137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433137#issuecomment-3189833933
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`p7zip` to `_7zz` migration progress:

(items with no notes, still todo)

* `pianoteq` - `pkgs/applications/audio/pianoteq/default.nix` - swapped and use auto unpack, not built
	* Needs passwords to reach src but has basic 7z unpack
* `jetbrains` - `pkgs/applications/editors/jetbrains/source/build.nix` - not built, need large tmp
* `winetricks` - `pkgs/applications/emulators/wine/winetricks.nix` - leave with symlinks
	* No (explicit) maintainers
		* Can be viewed as part of wine
	* Used at runtime
	* [winetricks/debian/control at 9006a3663212c11cd2c491c47cd9d95ba38fe29c · Winetricks/winetricks · GitHub](https://github.com/Winetricks/winetricks/blob/9006a3663212c11cd2c491c47cd9d95ba38fe29c/debian/control#L15)
		* Debian's 7zip has all outputs, might need to keep at least as our `p7zip` symlink
	* Not tested at runtime
* `kdePackages.ark` - `pkgs/applications/kde/ark/default.nix` - swapped and tested
	* Used as build input and at runtime
	* Builds fine
	* Opened `7z` file
	* Extracted `7z` file
* `lutris` - `pkgs/applications/misc/lutris/default.nix` - leave with symlinks
	* Used at runtime
	* [lutris/lutris/util/linux.py at master · lutris/lutris · GitHub](https://github.com/lutris/lutris/blob/master/lutris/util/linux.py#L33)
		* Expects `7z` bin
* `playonlinux` - `pkgs/applications/misc/playonlinux/default.nix` - leave symlinks
	* v4 rather than v5
	* Used at runtime
	* [POL-POM-4/python/mainwindow.py at 00fb25bf75df8438b309195eca2b6ac74e471c21 · PlayOnLinux/POL-POM-4 · GitHub](https://github.com/PlayOnLinux/POL-POM-4/blob/00fb25bf75df8438b309195eca2b6ac74e471c21/python/mainwindow.py#L1324)
		* Expects `7z` bin
* `sweethome3d` - `pkgs/applications/misc/sweethome3d/linux.nix` - swapped
	* Used as build input
	* Builds fine
* `balatro` - `pkgs/by-name/ba/balatro/package.nix` - swapped and adjusted exe call in package
	* Need the game
	* Used at build time in the `buildPhase` to extract
	* Adjusted exe call
	* Not built as I don't have the game, but it controls where it wants the source output so should work exactly the same
* `bink-player` - `pkgs/by-name/bi/bink-player/package.nix` - swapped and use auto unpack (after accounting for no subdir produced)
* `binwalk`- `pkgs/by-name/bi/binwalk/package.nix` - swapped, code seems to be ok with `7zz` but not tested
	* Used at runtime
	* [binwalk/src/extractors/sevenzip.rs at d8905c2611e245fbd96974e3b7ef4bc3f0037b89 · ReFirmLabs/binwalk · GitHub](https://github.com/ReFirmLabs/binwalk/blob/d8905c2611e245fbd96974e3b7ef4bc3f0037b89/src/extractors/sevenzip.rs#L27)
		* Seems to use `7zz` but that'd mean `p7zip` doesn't (currently) as it only provides `7z`, `7zr`, `7za`
	* Built fine but need to check behaviour at runtime with `7z` files
* `bottles{,-unwrapped}` - `pkgs/by-name/bo/bottles-unwrapped/package.nix` - used at runtime, left as-is
	* Used in `propogatedBuildInputs`
	* Usage is unclear looking through the code, left as is
* `pkgs/by-name/br/briar-desktop/package.nix` - swapped and adjusted exec call in package
	* With the move to `p7zip` wrapper it was getting `errno=13 : Permission denied` on the `.jar` file.
		* Previous version must have automatically `chmod`ed to make it writable since it was building fine
			* <https://hydra.nixos.org/job/nixpkgs/trunk/briar-desktop.x86_64-linux#tabs-status>
	* Used to add/replace a file in a `.zip` and then add/replace that `.zip` into a `.jar`
	* Adjusted exe call
	* Built fine with a `chmod +w` on the `.jar` for the perms issue
* `dockutil` - `pkgs/by-name/do/dockutil/package.nix` - darwin only, untouched
* `dsq` - `pkgs/by-name/ds/dsq/package.nix` - swapped and adjusted exe call in package
	* Used in check phase to unpack test data
	* Adjusted exe call
	* Built fine
* `dtrx` - `pkgs/by-name/dt/dtrx/package.nix` - used at runtime, left as-is
	* Used at runtime
	* [dtrx/dtrx/dtrx.py at fb61df037f5303e5e348c16e3afbc103a8568f35 · dtrx-py/dtrx · GitHub](https://github.com/dtrx-py/dtrx/blob/fb61df037f5303e5e348c16e3afbc103a8568f35/dtrx/dtrx.py#L722-L732)
		* Wants `7z`
* `eaglemode` - `pkgs/by-name/ea/eaglemode/package.nix` - used at runtime, left as-is
	* wants `7z`
		* `eaglemode-0.96.3/res/emFileMan/scripts/emArch.sh`
	* wants `7za`
		* `eaglemode-0.96.3/res/emFileMan/scripts/emArch.js`
* `pkgs/by-name/ex/exactaudiocopy/package.nix`
* `pkgs/by-name/fa/far2l/package.nix`
* `pkgs/by-name/fi/figma-linux/package.nix`
* `pkgs/by-name/fu/fuse-7z-ng/package.nix`
* `pkgs/by-name/ho/hostsblock/package.nix`
* `pkgs/by-name/kc/kcc/package.nix`
* `pkgs/by-name/ki/kinect-audio-setup/package.nix`
* `pkgs/by-name/ki/kissat/package.nix`
* `lightburn` - `pkgs/by-name/li/lightburn/package.nix` - swapped and use auto unpack (force `sourceRoot = ".";` to avoid changing the build)
	* Used at build time to extract
	* Built fine
* `pkgs/by-name/lo/losslesscut-bin/build-from-windows.nix`
* `pkgs/by-name/ma/mas/package.nix`
* `pkgs/by-name/mc/mcomix/package.nix`
* `pkgs/by-name/my/mysides/package.nix`
* `pkgs/by-name/r2/r2mod_cli/package.nix`
* `pkgs/by-name/ra/rarcrack/package.nix`
* `pkgs/by-name/ro/rounded-mgenplus/package.nix`
* `pkgs/by-name/sa/sabnzbd/package.nix`
* `pkgs/by-name/sh/shanggu-fonts/package.nix`
* `pkgs/by-name/sk/skyscraper/package.nix`
* `pkgs/by-name/sn/snap7/package.nix`
* `pkgs/by-name/sv/svp/package.nix`
* `pkgs/by-name/un/unblob/package.nix`
* `pkgs/by-name/vk/vk-cli/package.nix`
* `pkgs/by-name/wa/wargus/package.nix`
* `pkgs/by-name/wa/warzone2100/package.nix`
* `webex` - `pkgs/by-name/we/webex/package.nix` - swapped and use auto unpack
	* Used at build time to extract
		* don't need to manually move `opt` from out of the subdir to current dir anymore since auto unpack moves there
	* Built fine
* `pkgs/by-name/wi/win-spice/package.nix`
* `pkgs/by-name/wo/woeusb-ng/package.nix`
* `pkgs/by-name/wo/woeusb/package.nix`
* `xarchiver` - `pkgs/by-name/xa/xarchiver/package.nix` - removed `p7zip`
	* No maintainers
	* Package added to `PATH` for runtime use
	* [xarchiver/src/window.c at cf8070289c496ebad385541641b45e40dd750817 · ib/xarchiver · GitHub](https://github.com/ib/xarchiver/blob/cf8070289c496ebad385541641b45e40dd750817/src/window.c#L1559)
	* With `_7zz`
		* Built fine
		* Opened 7z file
		* Extracted 7z file
	* Without `_7zz`
		* Built fine
		* Opened 7z file
		* Extracted 7z file
* `pkgs/by-name/ya/yandex-music/package.nix`
* `pkgs/by-name/zd/zdoom/package.nix`
* `pkgs/development/python-modules/datalad/default.nix`
* `pkgs/development/python-modules/extractcode/7z.nix`
* `pkgs/development/python-modules/patool/default.nix`
* `pkgs/games/spring/default.nix`
* `pkgs/os-specific/linux/ply/default.nix`
* `pkgs/os-specific/linux/prl-tools/default.nix`
* `pkgs/tools/cd-dvd/unetbootin/default.nix`
