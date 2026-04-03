From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minizip-ng: seperate into minizip-ng und minizip-ng-compat
Date: Fri, 03 Apr 2026 19:30:54 +0000
Message-ID: <506069.c4184887757@nixpkgs.nixlore.dev>
In-Reply-To: <506069@nixpkgs.nixlore.dev>
References: <506069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506069#issuecomment-4184887757
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does compat mode actually make changes to the files other than their placement and naming? As you can tell, I am no minizip-ng expert, just became maintainer by default.

What actually changes the placement and naming is the `MZ_LIB_SUFFIX` flag. If not set, it will default to empty when `MZ_COMPAT` is enabled and `-ng` when disabled. 

Functionally when `MZ_COMPAT` is enabled, a few extra headers are generated (ioapi.h, unzip.h, zip.h) which would normally not be included and the necessary functions in the shared object are also generated (see bellow). 

```
  [D] fill_fopen64_filefunc
  [D] fill_fopen_filefunc
  [D] fill_memory_filefunc
  [D] fill_win32_filefunc
  [D] fill_win32_filefunc64
  [D] fill_win32_filefunc64A
  [D] mz_stream_ioapi_create
  [D] mz_stream_ioapi_delete
  [D] mz_stream_ioapi_set_filefunc
  [D] mz_stream_ioapi_set_filefunc64
  [D] unzClose
  [D] unzCloseCurrentFile
  [D] unzClose_MZ
  [D] unzEndOfFile
  [D] unzGetCurrentFileInfo
  [D] unzGetCurrentFileInfo64
  [D] unzGetFilePos
  [D] unzGetFilePos64
  [D] unzGetGlobalComment
  [D] unzGetGlobalInfo
  [D] unzGetGlobalInfo64
  [D] unzGetHandle_MZ
  [D] unzGetLocalExtrafield
  [D] unzGetOffset
  [D] unzGetOffset64
  [D] unzGetStream
  [D] unzGetStream_MZ
  [D] unzGoToFilePos
  [D] unzGoToFilePos64
  [D] unzGoToFirstFile
  [D] unzGoToNextFile
  [D] unzLocateFile
  [D] unzOpen
  [D] unzOpen2
  [D] unzOpen2_64
  [D] unzOpen64
  [D] unzOpenCurrentFile
  [D] unzOpenCurrentFile2
  [D] unzOpenCurrentFile3
  [D] unzOpenCurrentFilePassword
  [D] unzOpen_MZ
  [D] unzReadCurrentFile
  [D] unzSeek
  [D] unzSeek64
  [D] unzSetOffset
  [D] unzSetOffset64
  [D] unzTell
  [D] unzTell64
  [D] unzeof
  [D] unztell
  [D] unztell64
  [D] zipClose
  [D] zipClose2_64
  [D] zipClose2_MZ
  [D] zipCloseFileInZip
  [D] zipCloseFileInZip64
  [D] zipCloseFileInZipRaw
  [D] zipCloseFileInZipRaw64
  [D] zipClose_64
  [D] zipClose_MZ
  [D] zipGetHandle_MZ
  [D] zipGetStream_MZ
  [D] zipOpen
  [D] zipOpen2
  [D] zipOpen2_64
  [D] zipOpen64
  [D] zipOpenNewFileInZip
  [D] zipOpenNewFileInZip2
  [D] zipOpenNewFileInZip2_64
  [D] zipOpenNewFileInZip3
  [D] zipOpenNewFileInZip3_64
  [D] zipOpenNewFileInZip4
  [D] zipOpenNewFileInZip4_64
  [D] zipOpenNewFileInZip5
  [D] zipOpenNewFileInZip64
  [D] zipOpenNewFileInZip_64
  [D] zipOpen_MZ
  [D] zipWriteInFileInZip
```

The fundamental issue we have is that some projects explicitly require the lib be called `minizip`, some `minizip-ng` and others accept both. Those that require `minizip-ng` do not need the compat headers and abi while those that require `minizip` only require the compat headers.

The simplest solution (for us), which fedora also did, was to simply build both variants and package them separately.
What we could technically do to get by with the minimum amount of builds is to build once in compat and create symlinks for the headers and write new cmake and pkgconfig files to properly link them (optionally also symlink the shared object). But that option is a lot of work and is prone to breaking.
