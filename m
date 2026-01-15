From: "vtrenton" <vtrenton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sonic-visualiser: compile failure (x86-linux)
Date: Thu, 15 Jan 2026 17:24:30 +0000
Message-ID: <480428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480428
X-GitHub-Login: vtrenton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Nix unstable package sonic-visualiser fails to build with exit error.

### Steps to reproduce

1. use nix unstable packages
2. `nix-shell -p sonic-visualiser` on x86 linux machine.

### Expected behaviour

package builds

### Screenshots

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/lyl03lj1m9r8p91ic7iqgjm8mgjp50iy-sonic-visualiser-4.5.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/isfqiym7ga9wx04zp2jf4ziqa7fb2bim-sonic-visualiser-4.5.1
       Last 25 log lines:
       > ../piper-vamp-cpp/vamp-server/simple-server.cpp:572:25: error: 'class piper_vamp::CountingPluginHandleMapper' has no member named 'pluginToHandle'
       >   572 |         auto h = mapper.pluginToHandle(freq.plugin);
       >       |                         ^~~~~~~~~~~~~~
       > ../piper-vamp-cpp/vamp-server/simple-server.cpp: In function 'int main(int, char**)':
       > ../piper-vamp-cpp/vamp-server/simple-server.cpp:748:33: error: 'class piper_vamp::CountingPluginHandleMapper' has no member named 'pluginToHandle'
       >   748 |                 auto h = mapper.pluginToHandle(request.finishRequest.plugin);
       >       |                                 ^~~~~~~~~~~~~~
       > [621/649] Compiling C++ object test-svcore-data-fileio.p/meson-generated_moc_CSVFormatTest.cpp.o
       > [622/649] Compiling C++ object test-svcore-data-fileio.p/svcore_data_fileio_test_svcore-data-fileio-test.cpp.o
       > In file included from ../svcore/data/fileio/test/svcore-data-fileio-test.cpp:16:
       > ../svcore/data/fileio/test/BogusAudioFileReaderTest.h: In member function 'void BogusAudioFileReaderTest::bogus_data()':
       > ../svcore/data/fileio/test/BogusAudioFileReaderTest.h:38:34: warning: 'QString::SkipEmptyParts' is deprecated [-Wdeprecated-declarations]
       >    38 |             .split(" ", QString::SkipEmptyParts);
       >       |                                  ^~~~~~~~~~~~~~
       > In file included from /nix/store/cm0w4zim0r53dmilrr5v5yas49801zq0-qtbase-5.15.18-dev/include/QtCore/QString:1,
       >                  from ../svcore/data/fileio/test/../AudioFileReaderFactory.h:19,
       >                  from ../svcore/data/fileio/test/AudioFileReaderTest.h:19,
       >                  from ../svcore/data/fileio/test/svcore-data-fileio-test.cpp:15:
       > /nix/store/cm0w4zim0r53dmilrr5v5yas49801zq0-qtbase-5.15.18-dev/include/QtCore/qstring.h:602:9: note: declared here
       >   602 |         SkipEmptyParts Q_DECL_ENUMERATOR_DEPRECATED
       >       |         ^~~~~~~~~~~~~~
       > [623/649] Compiling C++ object test-svcore-data-fileio.p/meson-generated_moc_CSVStreamWriterTest.cpp.o
       > [624/649] Compiling C++ object sonic-visualiser.p/main_MainWindow.cpp.o
       > [625/649] Compiling C++ object piper-vamp-simple-server.p/vamp-plugin-sdk_src_vamp-hostsdk_PluginLoader.cpp.o
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/lyl03lj1m9r8p91ic7iqgjm8mgjp50iy-sonic-visualiser-4.5.1.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05pre927018.1412caf7bf9e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/c126faazjcllyfyh28hhhgd97dajc9iq-nixos/nixos`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/480428
