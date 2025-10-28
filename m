From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpsoffice-cn: fix md5hash and dbus
Date: Tue, 28 Oct 2025 02:10:23 +0000
Message-ID: <456204.c3454140661@nixpkgs.nixlore.dev>
In-Reply-To: <456204@nixpkgs.nixlore.dev>
References: <456204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456204#issuecomment-3454140661
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I open it on my machine, it crashes.
```cpp
(gdb) bt
#0  0x00007f4f6fa584a7 in kso_qt::QLibrary::resolve(char const*) ()
   from /nix/store/zmilcwg1qxabwly5qhhkjak2x65cvyh3-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/libQt5CoreKso.so.5
#1  0x00007f4f822eb470 in ?? ()
   from /nix/store/zmilcwg1qxabwly5qhhkjak2x65cvyh3-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/libQt5DBusKso.so.5
#2  0x00007f4f8229fa3f in kso_qt::QDBusConnection::localMachineId() ()
   from /nix/store/zmilcwg1qxabwly5qhhkjak2x65cvyh3-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/libQt5DBusKso.so.5
#3  0x00007f4f6ea788cc in ?? ()
   from /nix/store/zmilcwg1qxabwly5qhhkjak2x65cvyh3-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/qt/plugins/platforminputcontexts/libfcitxplatforminputcontextplugin.so
#4  0x00007f4f6ea78c8a in ?? ()
   from /nix/store/zmilcwg1qxabwly5qhhkjak2x65cvyh3-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/qt/plugins/platforminputcontexts/libfcitxplatforminputcontextplugin.so
#5  0x00007f4f6ea6c691 in ?? ()
   from /nix/store/zmilcwg1qxabwly5qhhkjak2x65cvyh3-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/qt/plugins/platforminputcontexts/libfcitxplatforminputcontextplugin.so
#6  0x00007f4f6ea7a7a1 in ?? ()
   from /nix/store/zmilcwg1qxabwly5qhhkjak2x65cvyh3-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/qt/plugins/platforminputcontexts/libfcitxplatforminputcontextplugin.so
#7  0x00007f4f70112437 in kso_qt::QPlatformInputContextFactory::create(kso_qt::QString const&) ()
   from /nix/store/zmilcwg1qxabwly5qhhkjak2x65cvyh3-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/libQt5GuiKso.so.5
#8  0x00007f4f6c938f09 in kso_qt::QXcbIntegration::initialize() ()
   from /nix/store/zmilcwg1qxabwly5qhhkjak2x65cvyh3-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/libQt5XcbQpaKso.so.5
#9  0x00007f4f70121174 in kso_qt::QGuiApplicationPrivate::eventDispatcherReady() ()
   from /nix/store/zmilcwg1qxabwly5qhhkjak2x65cvyh3-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/libQt5GuiKso.so.5
#10 0x00007f4f6fa5fedb in kso_qt::QCoreApplicationPrivate::init() ()
   from /nix/store/zmilcwg1qxabwly5qhhkjak2x65cvyh3-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/libQt5CoreKso.so.5
#11 0x00007f4f7011ce99 in kso_qt::QGuiApplicationPrivate::init() ()
   from /nix/store/zmilcwg1qxabwly5qhhkjak2x65cvyh3-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/libQt5GuiKso.so.5
#12 0x00007f4f70999c19 in kso_qt::QApplicationPrivate::init() ()
   from /nix/store/zmilcwg1qxabwly5qhhkjak2x65cvyh3-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/libQt5WidgetsKso.so.5
#13 0x00007f4f71e7124e in KCoreApplication::KCoreApplication(int&, char**, kso_qt::QString const&, kso_qt::QString const&, kso_qt::QString const&, bool, kso_qt::QPlatformIntegrationConfig*) () from /nix/store/zmilcwg1qxabwly5qhhkjak2x65cvyh3-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/libksolite.so
#14 0x00007f4f73596e25 in KPromeApplication::KPromeApplication(int&, char**, kso_qt::QString const&, kso_qt::QString const&, kso_qt::QString const&, kso_qt::QPlatformIntegrationConfig*) () from /nix/store/zmilcwg1qxabwly5qhhkjak2x65cvyh3-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/libkprometheus.so
#15 0x00007f4f73593c78 in xmain ()
   from /nix/store/zmilcwg1qxabwly5qhhkjak2x65cvyh3-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/libkprometheus.so
#16 0x000055b254e647ea in ?? ()
--Type <RET> for more, q to quit, c to continue without paging--
#17 0x000055b254e62b93 in ?? ()
#18 0x000055b254e5e9ec in ?? ()
#19 0x000055b254e5c46e in ?? ()
#20 0x00007f4f8202a4d8 in __libc_start_call_main () from /nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/lib/libc.so.6
#21 0x00007f4f8202a59b in __libc_start_main_impl () from /nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/lib/libc.so.6
#22 0x000055b254d929b9 in _start ()

```
