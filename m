From: "agowa" <agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] biglybt: Add 'swt' to biglybt package dependencies
Date: Mon, 01 Sep 2025 08:21:34 +0000
Message-ID: <438876.c3241364076@nixpkgs.nixlore.dev>
In-Reply-To: <438876@nixpkgs.nixlore.dev>
References: <438876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438876#issuecomment-3241364076
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note to reviewers, before this PR the application just refused to start a GUI. Also ensure to delete `~/.swt` and `~/.biglybt` before testing.

After this patch:
* ~the application at first appears to start, but a lot of actions cause it to crash. But this is enough to switch from gtk3 to gtk2 mode in the options. That one appears to be more stable then.~
* ~Also when trying to download a torrent like e.g. the Archlinux iso it crashes with a Permission error. (So far only starting it with sudo permissions worked, I have not yet identified what exactly it tries to access that causes the permission error, it shouldn't be a network port as I configured high ports and it shouldn't be the download directory within my home directory either.)~ Appears to have been caused by having had checked the setting to use sparse files.
* Also the application is not particularly happy about my suggested fix for the SWT library as it detects it as outdated and failing to update it.
https://github.com/user-attachments/assets/f249ecb4-0ded-4905-be19-43bb1228bca7

* Another open task is to add WebKit into this package as well, as it complains about it being missing when clicking on the Dashboard. But for the most part this doesn't appear to affect core functionalities.
https://github.com/user-attachments/assets/5774afb3-f017-4bda-a827-ca0653701871

* Trying to load the QubesOS torrent `https://mirrors.edge.kernel.org/qubes/iso/Qubes-R4.2.4-x86_64.torrent` (both via URL and when when selected from the file system) crashes the application `C  [libgdk-3.so.0+0x542e1] gdk_window_get_screen+0x21` and `[20,463s][warning][os] Loading hsdis library failed`
   * Trying to load the ArchLinux ISO via the magnet link `magnet:?xt=urn:btih:ffb48118162732c8f56ad3e5a5612f2dd1a2be72&dn=archlinux-2025.08.01-x86_64.iso` works.
   * Trying to download the ArchLinux ISO via URL or .torrent file `https://archlinux.org/releng/releases/2025.08.01/torrent/` also works.
   * Not sure what exactly is going wrong here...

I'd still say that this PR improves the application but it doesn't make it fully working either (yet). Help investigating would be appreciated.
