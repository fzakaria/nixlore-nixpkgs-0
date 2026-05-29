From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble: 1.5.857 -> 1.5.901
Date: Fri, 29 May 2026 16:36:38 +0000
Message-ID: <523052.c4577585816@nixpkgs.nixlore.dev>
In-Reply-To: <523052@nixpkgs.nixlore.dev>
References: <523052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523052#issuecomment-4577585816
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does compile and use fine, does hang on exit though, investigating…
```log
Heaviest stack for the main thread of the target process:
  11  start + 6992 (dyld + 130560) [0x18c003e00]
  11  main + 12084 (.Mumble-wrapped + 2781440) [0x103037100]
  11  QApplication::~QApplication() + 932 (libQt5Widgets.5.dylib + 63504) [0x10589b810]
  11  QObject::~QObject() + 296 (libQt5Core.5.dylib + 2374540) [0x106767b8c]
  11  void doActivate<false>(QObject*, int, void**) + 1284 (libQt5Core.5.dylib + 2411504) [0x106770bf0]
  11  QDnsLookupThreadPool::_q_applicationDestroyed() + 24 (libQt5Network.5.dylib + 700184) [0x104a4af18]
  11  QThreadPoolPrivate::waitForDone(int) + 96 (libQt5Core.5.dylib + 201640) [0x1065553a8]
  11  QWaitCondition::wait(QMutex*, QDeadlineTimer) + 120 (libQt5Core.5.dylib + 214624) [0x106558660]
  11  QWaitConditionPrivate::wait(QDeadlineTimer) + 48 (libQt5Core.5.dylib + 214872) [0x106558758]
  11  __psynch_cvwait + 8 (libsystem_kernel.dylib + 17676) [0x18c38150c]
 *11  psynch_cvcontinue + 0 (pthread + 17948) [0xfffffe000b6c02ec]
```
Does look like it's some DNS Related issue again. I seem to remember that this was also the case the last time? I'll try a restart first to see if that changes things. -> Also hangs after restart, so reproducible. [I'll open another bug report upstream](https://github.com/mumble-voip/mumble/issues/7147#issuecomment-4577953445).
