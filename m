From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] p7zip: adjust to symlink to _7zz
Date: Fri, 15 Aug 2025 16:07:25 +0000
Message-ID: <433137.c3192033866@nixpkgs.nixlore.dev>
In-Reply-To: <433137@nixpkgs.nixlore.dev>
References: <433137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433137#issuecomment-3192033866
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, summary of the investigation & migration:

Before:
```
λ rg "\s+p7zip\," --files-with-matches | wc -l
55
```
After:
```
λ rg "\s+p7zip\," --files-with-matches | wc -l
27
```
---

* `pianoteq` - `pkgs/applications/audio/pianoteq/default.nix` - swapped and use auto unpack (force `sourceRoot = ".";` to avoid changing the build), not built
	* Needs passwords to reach src but has basic 7z unpack
	* Used the fixed `sourceRoot` method to avoid changing into subdir.
		* Could probably drop `sourceRoot` and switch the `mv` in `installPhase` to remove the `Pianoteq*/` prefix but I wont since I don't have the source
* `jetbrains` - `pkgs/applications/editors/jetbrains/source/build.nix` - not switched because not built, need large tmp
	* Unsure why it needs it
* `winetricks` - `pkgs/applications/emulators/wine/winetricks.nix` - leave symlinks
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
* `lutris` - `pkgs/applications/misc/lutris/default.nix` - leave symlinks
	* Used at runtime
	* Expects `7z` bin
		* [lutris/lutris/util/linux.py at master · lutris/lutris · GitHub](https://github.com/lutris/lutris/blob/master/lutris/util/linux.py#L33)
* `playonlinux` - `pkgs/applications/misc/playonlinux/default.nix` - leave symlinks
	* v4 rather than v5
	* Used at runtime
	* Expects `7z` bin
		* [POL-POM-4/python/mainwindow.py at 00fb25bf75df8438b309195eca2b6ac74e471c21 · PlayOnLinux/POL-POM-4 · GitHub](https://github.com/PlayOnLinux/POL-POM-4/blob/00fb25bf75df8438b309195eca2b6ac74e471c21/python/mainwindow.py#L1324)
* `sweethome3d` - `pkgs/applications/misc/sweethome3d/linux.nix` - swapped
	* Used as build input
	* Builds fine
	* Launches fine
* `balatro` - `pkgs/by-name/ba/balatro/package.nix` - swapped and adjusted exe call in package
	* Need the game
	* Used at build time in the `buildPhase` to extract
	* Adjusted exe call
	* Not built as I don't have the game, but it controls where it wants the source output so should work exactly the same
* `bink-player` - `pkgs/by-name/bi/bink-player/package.nix` - swapped and use auto unpack (after accounting for no subdir produced)
	* Used at build time to unpack source
	* Built fine
* `binwalk`- `pkgs/by-name/bi/binwalk/package.nix` - swapped, code seems to be ok with `7zz` but not tested
	* Used at runtime
	* Actually wants `7zz`
		* [binwalk/src/extractors/sevenzip.rs at d8905c2611e245fbd96974e3b7ef4bc3f0037b89 · ReFirmLabs/binwalk · GitHub](https://github.com/ReFirmLabs/binwalk/blob/d8905c2611e245fbd96974e3b7ef4bc3f0037b89/src/extractors/sevenzip.rs#L27)
		* Would mean mean `p7zip` doesn't (currently) work as it only provides `7z`, `7zr`, `7za`
	* Built fine but not checked behaviour
* `bottles{,-unwrapped}` - `pkgs/by-name/bo/bottles-unwrapped/package.nix` - used at runtime, left as-is
	* Used in `propogatedBuildInputs`
	* Usage is unclear looking through the code, left as is
* `briar-desktop` - `pkgs/by-name/br/briar-desktop/package.nix` - swapped and adjusted exec call in package
	* Used to add/replace a file in a `.zip` and then add/replace that `.zip` into a `.jar`
	* With the move to `p7zip` wrapper it was getting `errno=13 : Permission denied` on the `.jar` file.
		* Previous version must have automatically `chmod`ed to make it writable since it was building fine
			* <https://hydra.nixos.org/job/nixpkgs/trunk/briar-desktop.x86_64-linux#tabs-status>
		* Added `chmod -w` to fix issue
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
* `exactaudiocopy` - `pkgs/by-name/ex/exactaudiocopy/package.nix` - swapped and adjusted exe call in package, uses wine so not ran
	* Used at build time to extract `.7z` and `.exe`
	* Built fine
	* Not ran because it's a wine package
* `far2l` - `pkgs/by-name/fa/far2l/package.nix` - swapped
	* Used at runtime
	* Source also contains a subset of `7z` `C` source code from `2408`
		* [multiarc/src/formats/7z/C/Sort.c](https://github.com/elfmz/far2l/blob/50221d41eb9297205b07a420e2c112fd09608ded/multiarc/src/formats/7z/C/Sort.c#L4)
	* Their nix want's `p7zip` "with shared library support" but the make target for their "correction" doesn't exist when I check, maybe it appears after running make to build all the other stuff
		* [far2l/far2lOverlays.nix at 50221d41eb9297205b07a420e2c112fd09608ded · elfmz/far2l · GitHub](https://github.com/elfmz/far2l/blob/50221d41eb9297205b07a420e2c112fd09608ded/far2lOverlays.nix#L20)
		* `make: *** No rule to make target 'bin/7z.so'.  Stop.`
	* Searches for `7zz` and `7z`
		* [far2l/far2l/bootstrap/view.sh at 50221d41eb9297205b07a420e2c112fd09608ded · elfmz/far2l · GitHub](https://github.com/elfmz/far2l/blob/50221d41eb9297205b07a420e2c112fd09608ded/far2l/bootstrap/view.sh#L126)
	  * custom also looks for both `7zz` and `7z`
		  * [far2l/multiarc/configs/plug/custom.ini at 50221d41eb9297205b07a420e2c112fd09608ded · elfmz/far2l · GitHub](https://github.com/elfmz/far2l/blob/50221d41eb9297205b07a420e2c112fd09608ded/multiarc/configs/plug/custom.ini#L6)
	  * Builds fine, not tested
* `figma-linux` - `pkgs/by-name/fi/figma-linux/package.nix` - leave symlinks, unsure why needed
	* Used at runtime
	* Couldn't find usage inside the code
* `fuse-7z-ng` - `pkgs/by-name/fu/fuse-7z-ng/package.nix` - **Actually needs `7z.so`**
	* Cant use the symlinks either as it needs `7z.so`
* `hostsblock` `pkgs/by-name/ho/hostsblock/package.nix` - leave symlinks
	* Used at runtime
	* Says it's happy with `7z`, `7za`, or `7zr` but actually:
		* [hostsblock/install.sh at 92fe6a9e059d4d905c5b1ad8811046344bfe1e2b · gaenserich/hostsblock · GitHub](https://github.com/gaenserich/hostsblock/blob/92fe6a9e059d4d905c5b1ad8811046344bfe1e2b/install.sh#L116)
		* [hostsblock/README.md at 92fe6a9e059d4d905c5b1ad8811046344bfe1e2b · gaenserich/hostsblock · GitHub](https://github.com/gaenserich/hostsblock/blob/92fe6a9e059d4d905c5b1ad8811046344bfe1e2b/README.md?plain=1#L58)
		* Wants `7za`
			* [hostsblock/src/hostsblock.sh at 92fe6a9e059d4d905c5b1ad8811046344bfe1e2b · gaenserich/hostsblock · GitHub](https://github.com/gaenserich/hostsblock/blob/92fe6a9e059d4d905c5b1ad8811046344bfe1e2b/src/hostsblock.sh#L585)
	* Since we're pinning `7za` to `${p7zip}/bin/7za` we could use that line to swap it to `7za`
* `kcc` - `pkgs/by-name/kc/kcc/package.nix` - **unsure, need to decide**
	* Used at runtime
	* Wants `7zz` on darwin, `7z` on linux, so is in theory broken on darwin as I'm pretty sure `p7zip` was originally only providing `7z`, `7zr`, `7za` on darwin too
		* [kcc/kindlecomicconverter/comicarchive.py at cab7cae71499917efc61412d584945a9cee1811a · ciromattia/kcc · GitHub](https://github.com/ciromattia/kcc/blob/cab7cae71499917efc61412d584945a9cee1811a/kindlecomicconverter/comicarchive.py#L31)
		* Options:
			* Also add `7zz` symlink even though it wasn't there before just to provide more compat
			* Swap `7zz` for `7z` matching the symlink copy
			* Or if we're going to edit the source, swap to `7zz` across the board and just use `_7zz` package
* `kinect-audio-setup` - `pkgs/by-name/ki/kinect-audio-setup/package.nix` - swapped and adjusted exe call in package, not built
	* Used to extract firmware, basic usage
	* Needs download and accepting TOS to build
* `kissat` - `pkgs/by-name/ki/kissat/package.nix` - leave symlinks
	* Used as check input
		* Technically the tests weren't run and compression tests are opt in, will be addressed in another PR
	* Wants `7z`
		* [kissat/test/test.c at 77bc7ea68afe80751a67df8561357f193e160fb1 · arminbiere/kissat · GitHub](https://github.com/arminbiere/kissat/blob/77bc7ea68afe80751a67df8561357f193e160fb1/test/test.c#L414)
* `lightburn` - `pkgs/by-name/li/lightburn/package.nix` - swapped and use auto unpack (force `sourceRoot = ".";` to avoid changing the build)
	* Used at build time to extract
	* Built fine
* `losslesscut-bin` - `pkgs/by-name/lo/losslesscut-bin/build-from-windows.nix` - swapped and adjusted exe call in package
	* Used at build time to unpack source
	* Not using the auto unpack to avoid messing with the build. It want's to move all files to $out
	* Brings in line with the darwin build using `_7zz` to unpack it's `.dmg`
* `mas` - `pkgs/by-name/ma/mas/package.nix` - **needs testing on darwin**
	* Used at build time to unpack `.pkg`
	* Even with original full `p7zip` with the package as-is
		* `bsdtar: Error opening archive: Failed to open 'Payload~'`
	* <https://hydra.nixos.org/job/nixpkgs/trunk/mas.x86_64-darwin>
		* It seems to build fine on actual darwin, maybe a difference in `p7zip` or `bsdtar` behaviour on `darwin`
* `mcomix` - `pkgs/by-name/mc/mcomix/package.nix` - leave symlinks, not tested
	* Wants `7z` exe
		* `mcomix/archive_tools.py`
		* `mcomix/constants.py`
		* `mcomix/strings.py`
	* Not tested at runtime
* `mysides` - `pkgs/by-name/my/mysides/package.nix` - **needs testing on darwin**
	* Same as `mas`
* `r2mod_cli` - `pkgs/by-name/r2/r2mod_cli/package.nix` - drop package
	* Drop since upstream is deleted (flathub also archived), cc @reedrw
	* Added a note to release and recommend switching to `r2modman`
* `rarcrack` - `pkgs/by-name/ra/rarcrack/package.nix` - incorrect build anyway, to address in another PR
	* Wants `7z` at runtime
		* [rarcrack/rarcrack.c at 413ea3a549f9ac1e5c1f4d7913881047bfaa71a6 · jaredsburrows/rarcrack · GitHub](https://github.com/jaredsburrows/rarcrack/blob/413ea3a549f9ac1e5c1f4d7913881047bfaa71a6/rarcrack.c#L29)
	* `nativeBuildInputs` and most `buildInputs` are unnecessary for the build AFAICT and `rarcrack` isn't wrapped so only has access to `7z` if its on your `PATH` already
* `rounded-mgenplus` - `pkgs/by-name/ro/rounded-mgenplus/package.nix` - swapped
	* Used at build time to extract source
	* Was leveraging unpack setup hook, keep forced `sourceRoot = ".";`
* `sbnzbd` - `pkgs/by-name/sa/sabnzbd/package.nix` - swapped, needs some runtime testing
	* Used at runtime
	* Searches for `7zz`, `7zzs`, `7za`, `7z` on linux, wants `7zz` on darwin, wants `7za.exe` on windows, should be fine
		* [sabnzbd/sabnzbd/newsunpack.py at 627797f8c7b4f54a028feb39de44dc9d7ecb2d36 · sabnzbd/sabnzbd · GitHub](https://github.com/sabnzbd/sabnzbd/blob/627797f8c7b4f54a028feb39de44dc9d7ecb2d36/sabnzbd/newsunpack.py#L116-L155)
* `shanggu-fonts` - `pkgs/by-name/sh/shanggu-fonts/package.nix` - swapped and adjusted exe call in package
	* Needed at build time to unpack multiple `.7z`
		* Could be migrated to `sources` in another PR
	* Adjusted exe usage
	* Built "fine"
		* Output structure is the same as before but arguably needs fixing.
		* E.g. one of the fonts in the output: `$out/share/fonts/truetype/0pvsvx9mx0g1hj1hj42glhi1bc7y3pi3-shanggu-fonts-1.022-serif/share/fonts/truetype/ShangguSerif-Medium.ttc`
		* A matter for another PR, cc @Cryolitia
* `skyscraper` - `pkgs/by-name/sk/skyscraper/package.nix` - leave symlinks
	* Used at runtime
	* Wants `7z`
		* [skyscraper/src/screenscraper.cpp at 4c9b268a11b5065dcb778036085fe202e054fad6 · Gemba/skyscraper · GitHub](https://github.com/Gemba/skyscraper/blob/4c9b268a11b5065dcb778036085fe202e054fad6/src/screenscraper.cpp#L490)
		* [skyscraper/src/screenscraper.cpp at 4c9b268a11b5065dcb778036085fe202e054fad6 · Gemba/skyscraper · GitHub](https://github.com/Gemba/skyscraper/blob/4c9b268a11b5065dcb778036085fe202e054fad6/src/screenscraper.cpp#L514)
* `snap7` - `pkgs/by-name/sn/snap7/package.nix` - swapped and use auto unpack after moving to `fetchurl`
	* Used to unpack in `fetchzip`. Adjusted to `fetchurl`, `_7zz` auto unpack. cc @freezeboy
	* Also tweaked to use `-C` to focus `make` on subdir rather than `cd` and removes need to reference `$src` in `preInstall`
	* Builds fine
* `svp` - `pkgs/by-name/sv/svp/package.nix` - swapped and adjusted exe call in package
	* Used in `installPhase` to unpack multiple `.7z` files
	* builds fine
* `unblob` - `pkgs/by-name/un/unblob/package.nix` - leave symlinks
	* Used at runtime
	* Wants `7z`
		* [unblob/python/unblob/handlers/compression/lzh.py at f8a97ba6e8570827eab476b605801c1a3c9011d5 · onekey-sec/unblob · GitHub](https://github.com/onekey-sec/unblob/blob/f8a97ba6e8570827eab476b605801c1a3c9011d5/python/unblob/handlers/compression/lzh.py#L65)
		* [unblob/python/unblob/handlers/compression/gzip.py at f8a97ba6e8570827eab476b605801c1a3c9011d5 · onekey-sec/unblob · GitHub](https://github.com/onekey-sec/unblob/blob/f8a97ba6e8570827eab476b605801c1a3c9011d5/python/unblob/handlers/compression/gzip.py#L87)
* `vk-cli` - `pkgs/by-name/vk/vk-cli/package.nix` - swapped and adjusted exe call in package
	* Used at build time to unpack
	* Added `sourceRoot = ".";` since the `.7z` only contains one file, removes need for `$tmp`
	* built fine
* `wargus` - `pkgs/by-name/wa/wargus/package.nix` - leave symlinks
	* Used at build time to unpack `.iso`
	* Could just change exe but decided to leave it
* `warzone2100` - `pkgs/by-name/wa/warzone2100/package.nix` - leave symlinks
	* Wants `7z` or `7za`
		* [warzone2100/cmake/FindZIP.cmake at master · Warzone2100/warzone2100 · GitHub](https://github.com/Warzone2100/warzone2100/blob/master/cmake/FindZIP.cmake#L32-L33)
	* Also runs the executable to check what it can do, cross-compilation concern for another PR
	* Built fine
* `webex` - `pkgs/by-name/we/webex/package.nix` - swapped and use auto unpack
	* Used at build time to extract
		* don't need to manually move `opt` from out of the subdir to current dir anymore since auto unpack moves there
	* Built fine
* `win-spice`- `pkgs/by-name/wi/win-spice/package.nix` - swapped and adjusted exe call in package
	* Used at build time to unpack several `.7z`
	* Adjusted exe usage
	* Builds fine
* `woeusb-ng` - `pkgs/by-name/wo/woeusb-ng/package.nix` - leave symlinks
	* Probably the same as woeusb, didn't check
* `woeusb` - `pkgs/by-name/wo/woeusb/package.nix` - leave symlinks
	* Wants `7z`
		* [WoeUSB/sbin/woeusb at 34b400d99d3c4089f487e1d4f7d71970b2d4429e · WoeUSB/WoeUSB · GitHub](https://github.com/WoeUSB/WoeUSB/blob/34b400d99d3c4089f487e1d4f7d71970b2d4429e/sbin/woeusb#L1796-L1799)
* `xarchiver` - `pkgs/by-name/xa/xarchiver/package.nix` - removed `p7zip` - **could need double checking**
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
* `yandex-music` - `pkgs/by-name/ya/yandex-music/package.nix` - leave symlinks
	* Wants `7z` in one build script, could `substituteInPlace`
		* [yandex-music-linux/repack.sh at 066a6c7f503304d2181db04c5ed379a80f9137b8 · cucumber-sp/yandex-music-linux · GitHub](https://github.com/cucumber-sp/yandex-music-linux/blob/066a6c7f503304d2181db04c5ed379a80f9137b8/repack.sh#L56)
* `zdoom` - `pkgs/by-name/zd/zdoom/package.nix` - swapped
	* Was used at build time to extract, was already using auto unpack
	* Built fine
* `python3.pkgs.datalad` - `pkgs/development/python-modules/datalad/default.nix` - leave symlinks
	* Used in tests
	* Expects `7z` at runtime but not wrapped
		* [datalad/datalad/support/external\_versions.py at aea09a72fe1fb1eb5dc56d2d8803c9515ba1bd88 · datalad/datalad · GitHub](https://github.com/datalad/datalad/blob/aea09a72fe1fb1eb5dc56d2d8803c9515ba1bd88/datalad/support/external_versions.py#L142)
	* built fine
* `python3.pkgs.extractcode-7z`/`python314Packages.extractcode-7z` - `pkgs/development/python-modules/extractcode/7z.nix` - swapped - **needs testing**
	* No maintainers
	* Used at runtime
	* Had prebuilt copies of `7z` and `7z.so` we replace with copies from our `p7zip`
	* Swap to link `7zz` as `7z` should be fine, removed the shared object
* `python3.pkgs.patool`/`python314Packages.patool` - `pkgs/development/python-modules/patool/default.nix` - swapped
	* Used at runtime
	* Wants any of `7z`, `7za`, `7zr`, `7zz`, `7zzs`
		* [patool/patoolib/\_\_init\_\_.py at bb6e99df4efc0c0180b92c2dea4ad5ba86a826f7 · wummel/patool · GitHub](https://github.com/wummel/patool/blob/bb6e99df4efc0c0180b92c2dea4ad5ba86a826f7/patoolib/__init__.py#L161)
	* Tests can probably be unskipped but that's for a separate PR
* `spring` - `pkgs/games/spring/default.nix` - leave symlinks
	* Wants `7z` or `7za` bin
		* `./spring_106.0/rts/build/cmake/FindSevenZip.cmake`
	* Includes public domain 7z source
		* `./spring_106.0/rts/lib/7z/7z.h` etc
* `linuxPackages.ply` - `pkgs/os-specific/linux/ply/default.nix` - swapped and adjusted exe call in package
	* used at build time in `preAutoreconf` to unpack "multiple archive formats transparently"
	* **Also needs `-snld` for `"Dangerous symbolic link path"`**
		* `ERROR: Dangerous link path was ignored : linux-6.12.41/tools/testing/selftests/powerpc/copyloops/copyuser_64.S : ../../../../../arch/powerpc/lib/copyuser_64.S`
	* Built fine
* `linuxPackages.prl-tools` - `pkgs/os-specific/linux/prl-tools/default.nix`  - swapped and adjusted exe call in package
	* Used at build time to unpack `.iso`
	* Also uses `undmg` but `7zz` can unpack`.dmg`s too
	* Built fine
* `unetbootin` - `pkgs/tools/cd-dvd/unetbootin/default.nix` - leave symlinks
	* Wants `7z`
		* [unetbootin/src/unetbootin/unetbootin.cpp at 48956c86f49a667a237c0eb5220e991fc65eed59 · unetbootin/unetbootin · GitHub](https://github.com/unetbootin/unetbootin/blob/48956c86f49a667a237c0eb5220e991fc65eed59/src/unetbootin/unetbootin.cpp#L297)
