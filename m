From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] _7zz: make array-bounds non-fatal for gcc 16
Date: Wed, 12 Aug 2026 20:14:46 +0000
Message-ID: <551961.rc3769993148@nixpkgs.nixlore.dev>
In-Reply-To: <551961.rc3769512630@nixpkgs.nixlore.dev>
References: <551961@nixpkgs.nixlore.dev> <551961.rc3769512630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551961#discussion_r3769993148
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_7/_7zz/package.nix b/pkgs/by-name/_7/_7zz/package.nix
> @@ -71,7 +71,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    env.NIX_CFLAGS_COMPILE = toString (
> -    lib.optionals stdenv.hostPlatform.isDarwin [
> +    [
> +      # GCC 16 fails due to what is ostensibly an out-of-bounds read, but it is
> +      # introduced by GCC's own optimizations; building with -O0 or -fno-inline
> +      # does not trigger a failure. Possibly related GCC bug:
> +      # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=122197
> +      "-Wno-error=array-bounds"

Hmm, this got me thinking. I've read through the relevant source and seen nothing problematic in it as best I can tell, though I'm not a C++ expert. I suppose it's possible that GCC could be introducing an issue though. However, I did just notice that there's a GCC patch available at the bottom of that GCC issue since I last looked at it (https://gcc.gnu.org/bugzilla/attachment.cgi?id=65250&action=edit), so I recompiled GCC 16.2 with that patch. With that patch, the errors visible in the log before are gone, and notably the author indicates there is no actual out-of-bounds access happening.
> I attached a proposed patch for [PR122197](https://gcc.gnu.org/bugzilla/show_bug.cgi?id=122197). The warning is emitted for an end-of-object clobber left by speculative devirtualization. Such a clobber does not access memory or generate code, and its optimizer-introduced type does not describe an actual out-of-bounds access.

So that issue should be a non-issue and not causing any problems.

However, further along there's a new error (full logs: [7zz.log](https://github.com/user-attachments/files/30997105/7zz.log)):
```
In file included from ../../Archive/Rar/../../Common/CreateCoder.h:6,
                 from ../../Archive/Rar/RarHandler.cpp:18:
In member function 'virtual ULONG CFilterCoder::AddRef()',
    inlined from 'T* CMyComPtr<T>::operator=(T*) [with T = ICompressCoder]' at ../../Archive/Rar/../../Common/../../Common/MyCom.h:27:16,
    inlined from 'T* CMyComPtr<T>::operator=(const CMyComPtr<T>&) [with T = ICompressCoder]' at ../../Archive/Rar/../../Common/../../Common/MyCom.h:33:56,
    inlined from 'virtual LONG NArchive::NRar::CHandler::Extract(const UInt32*, UInt32, Int32, IArchiveExtractCallback*)' at ../../Archive/Rar/RarHandler.cpp:1695:21:
../../Archive/Rar/../../Common/../../Common/MyCom.h:383:16: error: array subscript 'CFilterCoder[0]' is partly outside array bounds of 'unsigned char [72]' [[-Werror=array-bounds=](https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Warray-bounds)]
  383 |     { return ++_m_RefCount; } \
      |                ^~~~~~~~~~~
../../Archive/Rar/../../Common/FilterCoder.h:163:3: note: in expansion of macro 'Z7_COM_ADDREF_RELEASE'
  163 |   Z7_COM_ADDREF_RELEASE
      |   ^~~~~~~~~~~~~~~~~~~~~
../../Archive/Rar/RarHandler.cpp: In member function 'virtual LONG NArchive::NRar::CHandler::Extract(const UInt32*, UInt32, Int32, IArchiveExtractCallback*)':
../../Archive/Rar/RarHandler.cpp:1480:57: note: object of size 72 allocated by 'operator new'
 1480 |   NCompress::CCopyCoder *copyCoderSpec = new NCompress::CCopyCoder;
      |                                                         ^~~~~~~~~~
In member function 'virtual ULONG CFilterCoder::AddRef()',
    inlined from 'T* CMyComPtr<T>::operator=(T*) [with T = ICompressCoder]' at ../../Archive/Rar/../../Common/../../Common/MyCom.h:27:16,
    inlined from 'T* CMyComPtr<T>::operator=(const CMyComPtr<T>&) [with T = ICompressCoder]' at ../../Archive/Rar/../../Common/../../Common/MyCom.h:33:56,
    inlined from 'virtual LONG NArchive::NRar::CHandler::Extract(const UInt32*, UInt32, Int32, IArchiveExtractCallback*)' at ../../Archive/Rar/RarHandler.cpp:1695:21:
../../Archive/Rar/../../Common/../../Common/MyCom.h:383:16: error: array subscript 'CFilterCoder[0]' is partly outside array bounds of 'unsigned char [72]' [[-Werror=array-bounds=](https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Warray-bounds)]
  383 |     { return ++_m_RefCount; } \
      |                ^~~~~~~~~~~
../../Archive/Rar/../../Common/FilterCoder.h:163:3: note: in expansion of macro 'Z7_COM_ADDREF_RELEASE'
  163 |   Z7_COM_ADDREF_RELEASE
      |   ^~~~~~~~~~~~~~~~~~~~~
../../Archive/Rar/RarHandler.cpp: In member function 'virtual LONG NArchive::NRar::CHandler::Extract(const UInt32*, UInt32, Int32, IArchiveExtractCallback*)':
../../Archive/Rar/RarHandler.cpp:1480:57: note: object of size 72 allocated by 'operator new'
 1480 |   NCompress::CCopyCoder *copyCoderSpec = new NCompress::CCopyCoder;
      |                                                         ^~~~~~~~~~
```
However, this one also passes with `-fno-inline`. Not sure what to do here given that this seems just slightly different from the original issue so I don't have a 100% way to confirm that GCC isn't introducing any issues here (e.g. no bugzilla report to compare to, i suppose).
