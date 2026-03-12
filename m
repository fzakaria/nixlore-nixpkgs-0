From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fuse3: define alias on Darwin
Date: Thu, 12 Mar 2026 07:59:48 +0000
Message-ID: <497429.c4044744891@nixpkgs.nixlore.dev>
In-Reply-To: <497429@nixpkgs.nixlore.dev>
References: <497429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497429#issuecomment-4044744891
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 497429`
Commit: `e422aa3ab42c0b73718bda6bc7186e7d174bce98`

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- android-file-transfer
- darwin.linux-builder
- darwin.linux-builder-x86_64
- gtk-frdp

  :white_check_mark: 12 packages built:

- afflib
- binwalk
- btfs
- diffoscope
- diffoscope.dist
- diffoscope.man
- dislocker
- fuse3
- ghidra-extensions.ghidraninja-ghidra-scripts
- s3backer
- sleuthkit
- squashfuse

---

Error logs: `aarch64-darwin`

android-file-transfer
<pre>	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1345.100.2)
	/nix/store/7523pggzxfpxymkarxyivf0wrnk826rj-gettext-0.26/lib/libintl.8.dylib (compatibility version 13.0.0, current version 13.5.0)
	/usr/lib/libc++.1.dylib (compatibility version 1.0.0, current version 2000.63.0)
[ 77%] Built target aft-mtp-mount
make[1]: *** [CMakeFiles/Makefile2:284: qt/CMakeFiles/android-file-transfer.dir/all] Error 2
make[1]: *** Attente des tâches non terminées....
[ 79%] Linking CXX executable aft-mtp-cli
ld: warning: dylib (/nix/store/ar3higrpqx1sbx9m28i5crsgmaffki49-openssl-3.6.1/lib/libcrypto.dylib) was built for newer macOS version (14.0) than being linked (11.0)
ld: warning: dylib (/nix/store/7523pggzxfpxymkarxyivf0wrnk826rj-gettext-0.26/lib/libintl.dylib) was built for newer macOS version (14.0) than being linked (11.0)
ld: warning: dylib (/nix/store/nx46x0jqb7lbvpwx9iv7n4sm20aisyjl-readline-8.3p3/lib/libreadline.dylib) was built for newer macOS version (14.0) than being linked (11.0)
/nix/var/nix/builds/nix-42265-1841753928/source/build/cli/aft-mtp-cli:
	/System/Library/Frameworks/IOKit.framework/Versions/A/IOKit (compatibility version 1.0.0, current version 275.0.0)
	/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation (compatibility version 150.0.0, current version 2420.0.0)
	/nix/store/ar3higrpqx1sbx9m28i5crsgmaffki49-openssl-3.6.1/lib/libcrypto.3.dylib (compatibility version 3.0.0, current version 3.0.0)
	/nix/store/nx46x0jqb7lbvpwx9iv7n4sm20aisyjl-readline-8.3p3/lib/libreadline.8.dylib (compatibility version 8.3.0, current version 8.3.0)
	/nix/store/7523pggzxfpxymkarxyivf0wrnk826rj-gettext-0.26/lib/libintl.8.dylib (compatibility version 13.0.0, current version 13.5.0)
	/usr/lib/libc++.1.dylib (compatibility version 1.0.0, current version 2000.63.0)
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1345.100.2)
[ 79%] Built target aft-mtp-cli
make: *** [Makefile:136: all] Error 2</pre>

gtk-frdp
<pre> 1671 |         g_warning (&quot;Content of a directory was requested!&quot;);
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../src/frdp-channel-clipboard.c:1598:41: note: initialize the variable &#x27;stream&#x27; to silence this warning
 1598 |   GFileInputStream               *stream;
      |                                         ^
      |                                          = NULL
../src/frdp-channel-clipboard.c:1716:47: warning: incompatible pointer types passing &#x27;struct fuse_entry_param *&#x27; to parameter of type &#x27;const struct fuse_darwin_entry_param *&#x27; [-Wincompatible-pointer-types]
 1716 |           fuse_reply_entry (request-&gt;request, &amp;entry);
      |                                               ^~~~~~
/nix/store/spag82b035qrpdxc5vdkc2wly57830b4-macfuse-stubs-5.1.3/include/fuse3/fuse_lowlevel.h:1495:2: note: passing argument to parameter here
 1495 |         fuse_reply_entry,
      |         ^
../src/frdp-channel-clipboard.c:1724:46: warning: incompatible pointer types passing &#x27;struct stat *&#x27; to parameter of type &#x27;const struct fuse_darwin_attr *&#x27; [-Wincompatible-pointer-types]
 1724 |           fuse_reply_attr (request-&gt;request, &amp;attr, 1);
      |                                              ^~~~~
/nix/store/spag82b035qrpdxc5vdkc2wly57830b4-macfuse-stubs-5.1.3/include/fuse3/fuse_lowlevel.h:1538:2: note: passing argument to parameter here
 1538 |         fuse_reply_attr,
      |         ^
10 warnings generated.
ninja: build stopped: subcommand failed.</pre>
