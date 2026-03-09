From: "Matoking" <Matoking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protontricks: can't install visual C++ runtime libraries
Date: Mon, 09 Mar 2026 19:27:21 +0000
Message-ID: <479497.c4026200375@nixpkgs.nixlore.dev>
In-Reply-To: <479497@nixpkgs.nixlore.dev>
References: <479497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479497#issuecomment-4026200375
X-GitHub-Login: Matoking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I investigated this briefly on Arch + Nix. The short version seems to be that Wine attempts to load a 32-bit/i386 version of FreeType but cannot find it?

https://github.com/Matoking/protontricks/issues/461#issuecomment-4026163616

> The "Wine cannot find FreeType" error is preceded by a `dlopen` call in the Wine code to load the FreeType library. Opening a shell in Protontricks using the following command:
> 
> ```sh
> $ protontricks -c bash 3191050
> ```
> 
> and then running `DL_DEBUG=all wine winecfg 2>&1` (which produces a lot of output) ends up with the following lines preceding the error:
> 
> ```
>     250761:     file=libfreetype.so.6 [0];  dynamically loaded by /home/matoking/.var/app/com.valvesoftware.Steam/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib/wine/i386-unix/win32u.so [0]
>     250761:     find library=libfreetype.so.6 [0]; searching
>     250761:      search cache=/nix/store/9l26qshd1kimgay1l8mqab8yb50cfdd7-glibc-2.42-51/etc/ld.so.cache
>     250761:      search path=/nix/store/9l26qshd1kimgay1l8mqab8yb50cfdd7-glibc-2.42-51/lib:/nix/store/xx06jbc5b0k5wfdb2fdg1d053wsqj347-xgcc-15.2.0-libgcc/lib           (system search path)
>     250761:       trying file=/nix/store/9l26qshd1kimgay1l8mqab8yb50cfdd7-glibc-2.42-51/lib/libfreetype.so.6
>     250761:       trying file=/nix/store/xx06jbc5b0k5wfdb2fdg1d053wsqj347-xgcc-15.2.0-libgcc/lib/libfreetype.so.6
>     250761:
> Wine cannot find the FreeType font library.  To enable Wine to
> use TrueType fonts please install a version of FreeType greater than
> or equal to 2.0.5.
> http://www.freetype.org
> ```
> 
> So, I'm guessing the FHS environment provided by Nix does not provide a 32-bit version of FreeType (note `lib/wine/i386-unix/win32u.so`), or Wine cannot find it? I checked both of the file paths in the output and neither of them exist. Looks like a problem with `steam-run`.
