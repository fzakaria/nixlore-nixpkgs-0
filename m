From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] lomiri-qt6: init
Date: Sun, 14 Dec 2025 15:41:09 +0000
Message-ID: <467662.c3651527720@nixpkgs.nixlore.dev>
In-Reply-To: <467662@nixpkgs.nixlore.dev>
References: <467662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467662#issuecomment-3651527720
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Morph builds, but segfaults on startup:
```
Thread 1 ".morph-browser-" received signal SIGSEGV, Segmentation fault.
0x00007fffe7558a12 in QQmlThread::internalCallMethodInThread(QQmlThread::Message*) ()
   from /nix/store/zgpfg77x3nq1x6f7xlbg01g4ql21yn2w-qtdeclarative-6.10.1/lib/libQt6Qml.so.6
(gdb) bt
#0  0x00007fffe7558a12 in QQmlThread::internalCallMethodInThread(QQmlThread::Message*) ()
   from /nix/store/zgpfg77x3nq1x6f7xlbg01g4ql21yn2w-qtdeclarative-6.10.1/lib/libQt6Qml.so.6
#1  0x00007fffe74b5dd3 in QQmlTypeLoader::load(QQmlRefPointer<QQmlDataBlob> const&, QQmlTypeLoader::Mode) ()
   from /nix/store/zgpfg77x3nq1x6f7xlbg01g4ql21yn2w-qtdeclarative-6.10.1/lib/libQt6Qml.so.6
#2  0x00007fffe74b66d0 in QQmlTypeLoader::getType(QUrl const&, QQmlTypeLoader::Mode) ()
   from /nix/store/zgpfg77x3nq1x6f7xlbg01g4ql21yn2w-qtdeclarative-6.10.1/lib/libQt6Qml.so.6
#3  0x00007fffe737102d in QQmlComponentPrivate::loadUrl(QUrl const&, QQmlComponent::CompilationMode) ()
   from /nix/store/zgpfg77x3nq1x6f7xlbg01g4ql21yn2w-qtdeclarative-6.10.1/lib/libQt6Qml.so.6
#4  0x0000555555589cee in BrowserApplication::initialize(QString const&, QString const&) ()
#5  0x000055555557f660 in WebbrowserApp::initialize() ()
#6  0x00005555555789b7 in main ()
```
