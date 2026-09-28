From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copybara: use jdk25_headless, add versionCheckHook
Date: Mon, 28 Sep 2026 20:37:26 +0000
Message-ID: <567325.c5878056428@nixpkgs.nixlore.dev>
In-Reply-To: <567325@nixpkgs.nixlore.dev>
References: <567325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567325#issuecomment-5878056428
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
         > Did not find version 20260921 in the output of the command /nix/store/90rn3kr101fbg73hk3a2d8padm2k5lwv-copybara-20260921/bin/copybara version
         > Sept 28, 2026 8:16:04 PM com.google.copybara.Main handleUnexpectedError
         > SEVERE: /var/empty/Library: Operation not permitted (command args: [version])
         > java.nio.file.FileSystemException: /var/empty/Library: Operation not permitted
         >   at java.base/sun.nio.fs.UnixException.translateToIOException(UnixException.java:100)
         >    at java.base/sun.nio.fs.UnixException.rethrowAsIOException(UnixException.java:106)
         >      at java.base/sun.nio.fs.UnixException.rethrowAsIOException(UnixException.java:111)
         >      at java.base/sun.nio.fs.UnixFileSystemProvider.createDirectory(UnixFileSystemProvider.java:418)
         >         at java.base/java.nio.file.Files.createDirectory(Files.java:647)
         >        at java.base/java.nio.file.Files.createAndCheckIsDirectory(Files.java:734)
         >      at java.base/java.nio.file.Files.createDirectories(Files.java:720)
         >      at com.google.copybara.Main.configureLog(Main.java:525)
         >         at com.google.copybara.Main.run(Main.java:134)
         >  at com.google.copybara.Main.main(Main.java:123)
         >
         > 0928 20:16:04.665 ERROR: /var/empty/Library: Operation not permitted (java.nio.file.FileSystemException: /var/empty/Library: Operation not permitted)
```
Skip the version test on darwin I guess.
