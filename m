From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kotatogram-desktop -> tg_owt
Date: Sat, 28 Mar 2026 05:48:46 +0000
Message-ID: <504273.c4147287407@nixpkgs.nixlore.dev>
In-Reply-To: <504273@nixpkgs.nixlore.dev>
References: <504273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504273#issuecomment-4147287407
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we don't need to override `tg_owt` in this package any longer (i.e. we should remove [this](https://github.com/NixOS/nixpkgs/blob/687fa2001f9ac53c4d7bafa21d4db8fdbbea632c/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix#L22-L46)). Relatedly, https://github.com/NixOS/nixpkgs/pull/503544 fixes this issue if we stop the override. There is another issue that crops up:
```
error: Cannot build '/nix/store/gxm2h6n6b8kxhwy0vsr0k8idd308lj77-kotatogram-desktop-unwrapped-1.4.9-unstable-2024-09-27.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/cla2n36c9kj2xlq2pdzwxrrfcavcxy29-kotatogram-desktop-unwrapped-1.4.9-unstable-2024-09-27
       Last 25 log lines:
       >       |     ^~~~~~~~~~~
       > /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/include/c++/15.2.0/bits/shared_ptr.h:1035:5: note: template argument deduction/substitution failed:
       > /build/source/Telegram/ThirdParty/tgcalls/tgcalls/StaticThreads.cpp:139:74: error: template argument 1 is invalid
       >   139 |   static std::shared_ptr<Threads> threads = std::make_shared<ThreadsImpl>(0);
       >       |                                             ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~
       > /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/include/c++/15.2.0/bits/shared_ptr.h:1051:5: note: candidate 3: 'template<class _Tp> std::shared_ptr<std::_UnboundedArray<_Tp> > std::make_shared(size_t, remove_extent_t<_Iter>&)'
       >  1051 |     make_shared(size_t __n, const remove_extent_t<_Tp>& __u)
       >       |     ^~~~~~~~~~~
       > /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/include/c++/15.2.0/bits/shared_ptr.h:1051:5: note: candidate expects 2 arguments, 1 provided
       > /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/include/c++/15.2.0/bits/shared_ptr.h:1078:5: note: candidate 4: 'template<class _Tp> std::shared_ptr<std::_BoundedArray<_Tp> > std::make_shared()'
       >  1078 |     make_shared()
       >       |     ^~~~~~~~~~~
       > /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/include/c++/15.2.0/bits/shared_ptr.h:1078:5: note: candidate expects 0 arguments, 1 provided
       > /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/include/c++/15.2.0/bits/shared_ptr.h:1093:5: note: candidate 5: 'template<class _Tp> std::shared_ptr<std::_BoundedArray<_Tp> > std::make_shared(remove_extent_t<_Iter>&)'
       >  1093 |     make_shared(const remove_extent_t<_Tp>& __u)
       >       |     ^~~~~~~~~~~
       > /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/include/c++/15.2.0/bits/shared_ptr.h:1093:5: note: template argument deduction/substitution failed:
       > /build/source/Telegram/ThirdParty/tgcalls/tgcalls/StaticThreads.cpp:139:74: error: template argument 1 is invalid
       >   139 |   static std::shared_ptr<Threads> threads = std::make_shared<ThreadsImpl>(0);
       >       |                                             ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~
       > At global scope:
       > cc1plus: note: unrecognized command-line option '-Wno-unqualified-std-cast-call' may have been intended to silence earlier diagnostics
       > cc1plus: note: unrecognized command-line option '-Wno-ambiguous-reversed-operator' may have been intended to silence earlier diagnostics
       > cc1plus: note: unrecognized command-line option '-Wno-deprecated-volatile' may have been intended to silence earlier diagnostics
       > ninja: build stopped: subcommand failed.
```
It looks like one of the submodules in `tdesktop` needs to get patched. https://github.com/TelegramMessenger/tgcalls/pull/50 fixes a similar issue. I think the patch is as follows, but it's not straightforward to me how to patch `telegram-desktop-unwrapped` and I can't get back to this for a few days.
```diff
diff --git a/tgcalls/StaticThreads.cpp b/tgcalls/StaticThreads.cpp
index db11059..af9223c 100644
--- a/tgcalls/StaticThreads.cpp
+++ b/tgcalls/StaticThreads.cpp
@@ -5,6 +5,7 @@
 
 #include <mutex>
 #include <algorithm>
+#include <thread>
 
 namespace tgcalls {
```
