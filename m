From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mumble: 1.5.939 -> 1.6.0-alpha2
Date: Mon, 16 Mar 2026 17:12:58 +0000
Message-ID: <495932.rc2941772093@nixpkgs.nixlore.dev>
In-Reply-To: <495932.rc2937837245@nixpkgs.nixlore.dev>
References: <495932@nixpkgs.nixlore.dev> <495932.rc2937837245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495932#discussion_r2941772093
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix

Not sure what disables the overlay for darwin, right now the build fails on trying to create the overlay:
```log
[1/4] Automatic RCC for ../../mumble_flags.qrc
[1/2] Install the project...
-- Install configuration: "Release"
-- Installing: /nix/store/cxfpb2nax93hn9xyf3b7yaly91xzkmzl-mumble-1.6.870/lib/mumble/plugins/liblink.dylib
-- Installing: /nix/store/cxfpb2nax93hn9xyf3b7yaly91xzkmzl-mumble-1.6.870/./Mumble.app
-- Installing: /nix/store/cxfpb2nax93hn9xyf3b7yaly91xzkmzl-mumble-1.6.870/./Mumble.app/Contents
-- Installing: /nix/store/cxfpb2nax93hn9xyf3b7yaly91xzkmzl-mumble-1.6.870/./Mumble.app/Contents/MacOS
-- Installing: /nix/store/cxfpb2nax93hn9xyf3b7yaly91xzkmzl-mumble-1.6.870/./Mumble.app/Contents/MacOS/Mumble
-- Installing: /nix/store/cxfpb2nax93hn9xyf3b7yaly91xzkmzl-mumble-1.6.870/./Mumble.app/Contents/Info.plist
* Creating overlay installer
cp: cannot stat 'libmumbleoverlay.dylib': No such file or directory
/nix/var/nix/b/489zirbczk8fvga3lhm1hssjj9/source/macx/scripts/build-overlay-installer: line 11: productbuild: command not found
mktemp: too few X's in template ‘mumble-overlay-installer’
xar: option requires an argument -- C
DEPRECATION WARNING:
	xar is no longer under active development by Apple.
	Clients of xar should pursue alternative archive formats.

Usage: /usr/bin/xar -[ctx][v] -f <archive> ...
	-c               Creates an archive
	-x               Extracts an archive
	-t               Lists an archive
	-f <filename>    Specifies an archive to operate on [REQUIRED!]
	-v               Print filenames as they are archived
	-C <path>        On extract, chdir to this location
	-n name          Provides a name for a subdocument
	-s <filename>    On extract, specifies the file to extract
	                      subdocuments to.
	                 On archival, specifies an xml file to add
	                      as a subdocument.
	-l               On archival, stay on the local device.
	-p               On extract, set ownership based on symbolic
	                      names, if possible.
	-P               On extract, set ownership based on uid/gid.
	--toc-cksum      Specifies the hashing algorithm to use for
	                      xml header verification.
	                      Valid values: sha1, sha256, and sha512
	                      Default: sha1
	--file-cksum     Specifies the hashing algorithm to use for
	                      file content verification.
	                      Valid values: sha1, sha256, and sha512
	                      Default: sha1
	--dump-toc-cksum      Prints out the ToC chksum in hex.
	                      The output is a hash of the ToC generated.
	                      Also prints out the algorithm used.
	                      by the checksum algorithm used during xar creation.
	--dump-toc=<filename> Has xar dump the xml header into the
	                      specified file.
	--dump-header    Prints out the xar binary header information
	--compression    Specifies the compression type to use.
	                      Valid values: none, gzip, bzip2, lzma
	                      Default: gzip
	-a               Synonym for "--compression=lzma"
	-j               Synonym for "--compression=bzip2"
	-z               Synonym for "--compression=gzip"
	--compression-args=arg Specifies arguments to be passed
	                       to the compression engine.
	--compress-heap  Compress entire heap instead of individual files.
	                      Currently limited to gzip compression.
	--list-subdocs   List the subdocuments in the xml header
	--extract-subdoc=name Extracts the specified subdocument
	                      to a document in cwd named <name>.xml
	--exclude        POSIX regular expression of files to 
	                      ignore while archiving.
	--rsize          Specifies the size of the buffer used
	                      for read IO operations in bytes.
	--coalesce-heap  When archived files are identical, only store one copy
	                      This option creates an archive which
	                      is not streamable
	--link-same      Hardlink identical files
	--no-compress    POSIX regular expression of files
	                      to archive, but not compress.
	--prop-include   File properties to include in archive
	--prop-exclude   File properties to exclude in archive
	--distribution   Only includes a subset of file properties
	                      appropriate for archive distribution
	--keep-existing  Do not overwrite existing files while extracting
	-k               Synonym for --keep-existing
	--keep-setuid    Preserve the suid/sgid bits when extracting
	--version        Print xar's version number
mkdir: cannot create directory ‘/Resources’: Read-only file system
mv: cannot move 'bg.png' to '/Resources/': No such file or directory
Print: Entry, "MumbleOverlayVersion", Does Not Exist
Print: Entry, "MumbleOverlayMinMumbleVersion", Does Not Exist
/nix/var/nix/b/489zirbczk8fvga3lhm1hssjj9/source/macx/scripts/build-overlay-installer: line 20: /upgrade.xml: Read-only file system
sed: can't read : No such file or directory
sed: can't read /Distribution: No such file or directory
/nix/var/nix/b/489zirbczk8fvga3lhm1hssjj9/source/macx/scripts/build-overlay-installer: line 24: pushd: no other directory
/nix/var/nix/b/489zirbczk8fvga3lhm1hssjj9/source/macx/scripts/build-overlay-installer: line 26: popd: directory stack empty
cp: cannot stat '/MumbleOverlay.pkg': No such file or directory
Traceback (most recent call last):
  File [35m"/nix/var/nix/b/489zirbczk8fvga3lhm1hssjj9/source/macx/scripts/osxdist.py"[0m, line [35m401[0m, in [35m<module>[0m
    [31mpackage_client[0m[1;31m()[0m
    [31m~~~~~~~~~~~~~~[0m[1;31m^^[0m
  File [35m"/nix/var/nix/b/489zirbczk8fvga3lhm1hssjj9/source/macx/scripts/osxdist.py"[0m, line [35m281[0m, in [35mpackage_client[0m
    [31mcreate_overlay_package[0m[1;31m()[0m
    [31m~~~~~~~~~~~~~~~~~~~~~~[0m[1;31m^^[0m
  File [35m"/nix/var/nix/b/489zirbczk8fvga3lhm1hssjj9/source/macx/scripts/osxdist.py"[0m, line [35m97[0m, in [35mcreate_overlay_package[0m
    raise Exception('build-overlay-installer failed')
[1;35mException[0m: [35mbuild-overlay-installer failed[0m
```
it feels to me that the disable overlay patch might still be required? Didn't have much time to look into this though.
