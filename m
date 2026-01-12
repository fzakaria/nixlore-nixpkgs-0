From: "maxammann" <maxammann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: xquartz
Date: Mon, 12 Jan 2026 11:24:33 +0000
Message-ID: <479312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479312
X-GitHub-Login: maxammann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like a different issue than: https://github.com/NixOS/nixpkgs/issues/389277

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

```
nix-shell -p xquartz
```

### Can Hydra reproduce this build failure?

Yes

### Link to Hydra build job

https://hydra.nixos.org/build/318925725

### Relevant log output

```console
Making all in src
make[2]: Entering directory '/nix/var/nix/builds/nix-33128-3728519769/quartz-wm/src'
  OBJC     dock-support-handler.o
In file included from dock-support-handler.m:32:
In file included from ./quartz-wm.h:42:
../lib/dock-support.h:53:5: warning: 'xp_init' is deprecated [-Wdeprecated-declarations]
   53 |     xp_init(options);
      |     ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/Xplugin.h:336:1: note: 'xp_init' has been explicitly marked deprecated here
  336 | XPLUGIN_VERSION_0
      | ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/Xplugin.h:96:27: note: expanded from macro 'XPLUGIN_VERSION_0'
   96 | #define XPLUGIN_VERSION_0 XPLUGIN_AVAILABILITY
      |                           ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/Xplugin.h:58:45: note: expanded from macro 'XPLUGIN_AVAILABILITY'
   58 | #define XPLUGIN_AVAILABILITY __attribute__((deprecated)) __attribute__((__visibility__("default")))
      |                                             ^
1 warning generated.
  OBJC     frame.o
In file included from frame.m:30:
In file included from ./quartz-wm.h:42:
../lib/dock-support.h:53:5: warning: 'xp_init' is deprecated [-Wdeprecated-declarations]
   53 |     xp_init(options);
      |     ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/Xplugin.h:336:1: note: 'xp_init' has been explicitly marked deprecated here
  336 | XPLUGIN_VERSION_0
      | ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/Xplugin.h:96:27: note: expanded from macro 'XPLUGIN_VERSION_0'
   96 | #define XPLUGIN_VERSION_0 XPLUGIN_AVAILABILITY
      |                           ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/Xplugin.h:58:45: note: expanded from macro 'XPLUGIN_AVAILABILITY'
   58 | #define XPLUGIN_AVAILABILITY __attribute__((deprecated)) __attribute__((__visibility__("default")))
      |                                             ^
1 warning generated.
  OBJC     main.o
In file included from main.m:29:
In file included from ./quartz-wm.h:42:
../lib/dock-support.h:53:5: warning: 'xp_init' is deprecated [-Wdeprecated-declarations]
   53 |     xp_init(options);
      |     ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/Xplugin.h:336:1: note: 'xp_init' has been explicitly marked deprecated here
  336 | XPLUGIN_VERSION_0
      | ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/Xplugin.h:96:27: note: expanded from macro 'XPLUGIN_VERSION_0'
   96 | #define XPLUGIN_VERSION_0 XPLUGIN_AVAILABILITY
      |                           ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/Xplugin.h:58:45: note: expanded from macro 'XPLUGIN_AVAILABILITY'
   58 | #define XPLUGIN_AVAILABILITY __attribute__((deprecated)) __attribute__((__visibility__("default")))
      |                                             ^
main.m:119:5: warning: 'asl_log' is deprecated: first deprecated in macOS 10.12 - os_log(3) has replaced asl(3) [-Wdeprecated-declarations]
  119 |     asl_log(aslc, NULL, ASL_LEVEL_ERR, "another window manager is running; exiting");
      |     ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/asl.h:586:5: note: 'asl_log' has been explicitly marked deprecated here
  586 | int asl_log(asl_object_t client, asl_object_t msg, int level, const char *format, ...) __printflike(4, 5) __not_tail_called __API_DEPRECATED("os_log(3) has replaced asl(3)", macosx(10.4,10.12), ios(2.0,10.0), watchos(2.0,3.0), tvos(9.0,10.0));
      |     ^
main.m:256:9: warning: 'asl_log' is deprecated: first deprecated in macOS 10.12 - os_log(3) has replaced asl(3) [-Wdeprecated-declarations]
  256 |         asl_log(aslc, NULL, ASL_LEVEL_ERR, "can't open default display");
      |         ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/asl.h:586:5: note: 'asl_log' has been explicitly marked deprecated here
  586 | int asl_log(asl_object_t client, asl_object_t msg, int level, const char *format, ...) __printflike(4, 5) __not_tail_called __API_DEPRECATED("os_log(3) has replaced asl(3)", macosx(10.4,10.12), ios(2.0,10.0), watchos(2.0,3.0), tvos(9.0,10.0));
      |     ^
main.m:327:9: warning: 'asl_log' is deprecated: first deprecated in macOS 10.12 - os_log(3) has replaced asl(3) [-Wdeprecated-declarations]
  327 |         asl_log(aslc, NULL, ASL_LEVEL_ERR, "can't open SHAPE server extension");
      |         ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/asl.h:586:5: note: 'asl_log' has been explicitly marked deprecated here
  586 | int asl_log(asl_object_t client, asl_object_t msg, int level, const char *format, ...) __printflike(4, 5) __not_tail_called __API_DEPRECATED("os_log(3) has replaced asl(3)", macosx(10.4,10.12), ios(2.0,10.0), watchos(2.0,3.0), tvos(9.0,10.0));
      |     ^
main.m:334:9: warning: 'asl_log' is deprecated: first deprecated in macOS 10.12 - os_log(3) has replaced asl(3) [-Wdeprecated-declarations]
  334 |         asl_log(aslc, NULL, ASL_LEVEL_ERR, "can't open AppleWM server extension");
      |         ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/asl.h:586:5: note: 'asl_log' has been explicitly marked deprecated here
  586 | int asl_log(asl_object_t client, asl_object_t msg, int level, const char *format, ...) __printflike(4, 5) __not_tail_called __API_DEPRECATED("os_log(3) has replaced asl(3)", macosx(10.4,10.12), ios(2.0,10.0), watchos(2.0,3.0), tvos(9.0,10.0));
      |     ^
main.m:364:13: warning: 'asl_log' is deprecated: first deprecated in macOS 10.12 - os_log(3) has replaced asl(3) [-Wdeprecated-declarations]
  364 |             asl_log(aslc, NULL, ASL_LEVEL_ERR, "Memory allocation error");
      |             ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/asl.h:586:5: note: 'asl_log' has been explicitly marked deprecated here
  586 | int asl_log(asl_object_t client, asl_object_t msg, int level, const char *format, ...) __printflike(4, 5) __not_tail_called __API_DEPRECATED("os_log(3) has replaced asl(3)", macosx(10.4,10.12), ios(2.0,10.0), watchos(2.0,3.0), tvos(9.0,10.0));
      |     ^
main.m:777:9: warning: 'asl_log' is deprecated: first deprecated in macOS 10.12 - os_log(3) has replaced asl(3) [-Wdeprecated-declarations]
  777 |         asl_log(aslc, NULL, ASL_LEVEL_WARNING, "couldn't create a shutdown timer, quitting now.");
      |         ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/asl.h:586:5: note: 'asl_log' has been explicitly marked deprecated here
  586 | int asl_log(asl_object_t client, asl_object_t msg, int level, const char *format, ...) __printflike(4, 5) __not_tail_called __API_DEPRECATED("os_log(3) has replaced asl(3)", macosx(10.4,10.12), ios(2.0,10.0), watchos(2.0,3.0), tvos(9.0,10.0));
      |     ^
main.m:1001:12: warning: 'asl_open' is deprecated: first deprecated in macOS 10.12 - os_log(3) has replaced asl(3); see os_log_create(3) [-Wdeprecated-declarations]
 1001 |     aslc = asl_open("quartz-wm", asl_facility, asl_opts);
      |            ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/asl.h:342:14: note: 'asl_open' has been explicitly marked deprecated here
  342 | asl_object_t asl_open(const char *ident, const char *facility, uint32_t opts) __API_DEPRECATED("os_log(3) has replaced asl(3); see os_log_create(3)", macosx(10.4,10.12), ios(2.0,10.0), watchos(2.0,3.0), tvos(9.0,10.0));
      |              ^
main.m:1007:5: warning: 'xp_dock_event_set_handler' is deprecated [-Wdeprecated-declarations]
 1007 |     qwm_dock_event_set_handler(dock_event_handler);
      |     ^
../lib/dock-support.h:46:36: note: expanded from macro 'qwm_dock_event_set_handler'
   46 | #define qwm_dock_event_set_handler xp_dock_event_set_handler
      |                                    ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/Xplugin.h:812:1: note: 'xp_dock_event_set_handler' has been explicitly marked deprecated here
  812 | XPLUGIN_VERSION_5
      | ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/Xplugin.h:67:27: note: expanded from macro 'XPLUGIN_VERSION_5'
   67 | #define XPLUGIN_VERSION_5 XPLUGIN_AVAILABILITY
      |                           ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/Xplugin.h:58:45: note: expanded from macro 'XPLUGIN_AVAILABILITY'
   58 | #define XPLUGIN_AVAILABILITY __attribute__((deprecated)) __attribute__((__visibility__("default")))
      |                                             ^
main.m:1022:9: warning: 'asl_log' is deprecated: first deprecated in macOS 10.12 - os_log(3) has replaced asl(3) [-Wdeprecated-declarations]
 1022 |         asl_log(aslc, NULL, ASL_LEVEL_ERR, "caught exception: %s", [str UTF8String]);
      |         ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/asl.h:586:5: note: 'asl_log' has been explicitly marked deprecated here
  586 | int asl_log(asl_object_t client, asl_object_t msg, int level, const char *format, ...) __printflike(4, 5) __not_tail_called __API_DEPRECATED("os_log(3) has replaced asl(3)", macosx(10.4,10.12), ios(2.0,10.0), watchos(2.0,3.0), tvos(9.0,10.0));
      |     ^
main.m:950:24: warning: variable 'pool' set but not used [-Wunused-but-set-variable]
  950 |     NSAutoreleasePool *pool;
      |                        ^
main.m:1156:18: warning: 'asl_new' is deprecated: first deprecated in macOS 10.12 - os_log(3) has replaced asl(3) [-Wdeprecated-declarations]
 1156 |     aslmsg msg = asl_new(ASL_TYPE_MSG);
      |                  ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/asl.h:514:14: note: 'asl_new' has been explicitly marked deprecated here
  514 | asl_object_t asl_new(uint32_t type) __API_DEPRECATED("os_log(3) has replaced asl(3)", macosx(10.4,10.12), ios(2.0,10.0), watchos(2.0,3.0), tvos(9.0,10.0));
      |              ^
main.m:1161:9: warning: 'asl_set' is deprecated: first deprecated in macOS 10.12 - os_log(3) has replaced asl(3) [-Wdeprecated-declarations]
 1161 |         asl_set(msg, "File", file);
      |         ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/asl.h:529:5: note: 'asl_set' has been explicitly marked deprecated here
  529 | int asl_set(asl_object_t obj, const char *key, const char *value) __API_DEPRECATED("os_log(3) has replaced asl(3)", macosx(10.4,10.12), ios(2.0,10.0), watchos(2.0,3.0), tvos(9.0,10.0));
      |     ^
main.m:1162:9: warning: 'asl_set' is deprecated: first deprecated in macOS 10.12 - os_log(3) has replaced asl(3) [-Wdeprecated-declarations]
 1162 |         asl_set(msg, "Function", function);
      |         ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/asl.h:529:5: note: 'asl_set' has been explicitly marked deprecated here
  529 | int asl_set(asl_object_t obj, const char *key, const char *value) __API_DEPRECATED("os_log(3) has replaced asl(3)", macosx(10.4,10.12), ios(2.0,10.0), watchos(2.0,3.0), tvos(9.0,10.0));
      |     ^
main.m:1165:13: warning: 'asl_set' is deprecated: first deprecated in macOS 10.12 - os_log(3) has replaced asl(3) [-Wdeprecated-declarations]
 1165 |             asl_set(msg, "Line", _line);
      |             ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/asl.h:529:5: note: 'asl_set' has been explicitly marked deprecated here
  529 | int asl_set(asl_object_t obj, const char *key, const char *value) __API_DEPRECATED("os_log(3) has replaced asl(3)", macosx(10.4,10.12), ios(2.0,10.0), watchos(2.0,3.0), tvos(9.0,10.0));
      |     ^
main.m:1171:5: warning: 'asl_vlog' is deprecated: first deprecated in macOS 10.12 - os_log(3) has replaced asl(3) [-Wdeprecated-declarations]
 1171 |     asl_vlog(aslc, msg, ASL_LEVEL_DEBUG, fmt, args);
      |     ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/asl.h:623:5: note: 'asl_vlog' has been explicitly marked deprecated here
  623 | int asl_vlog(asl_object_t obj, asl_object_t msg, int level, const char *format, va_list ap) __printflike(4, 0) __not_tail_called __API_DEPRECATED("os_log(3) has replaced asl(3)", macosx(10.4,10.12), ios(2.0,10.0), watchos(2.0,3.0), tvos(9.0,10.0));
      |     ^
main.m:1175:9: warning: 'asl_free' is deprecated: first deprecated in macOS 10.12 - os_log(3) has replaced asl(3) [-Wdeprecated-declarations]
 1175 |         asl_free(msg);
      |         ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/asl.h:650:6: note: 'asl_free' has been explicitly marked deprecated here
  650 | void asl_free(asl_object_t obj) __API_DEPRECATED("os_log(3) has replaced asl(3)", macosx(10.4,10.12), ios(2.0,10.0), watchos(2.0,3.0), tvos(9.0,10.0));
      |      ^
main.m:1184:5: warning: 'asl_vlog' is deprecated: first deprecated in macOS 10.12 - os_log(3) has replaced asl(3) [-Wdeprecated-declarations]
 1184 |     asl_vlog(aslc, NULL, ASL_LEVEL_DEBUG, fmt, args);
      |     ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/asl.h:623:5: note: 'asl_vlog' has been explicitly marked deprecated here
  623 | int asl_vlog(asl_object_t obj, asl_object_t msg, int level, const char *format, va_list ap) __printflike(4, 0) __not_tail_called __API_DEPRECATED("os_log(3) has replaced asl(3)", macosx(10.4,10.12), ios(2.0,10.0), watchos(2.0,3.0), tvos(9.0,10.0));
      |     ^
18 warnings generated.
  OBJC     utils.o
In file included from utils.m:30:
In file included from ./quartz-wm.h:42:
../lib/dock-support.h:53:5: warning: 'xp_init' is deprecated [-Wdeprecated-declarations]
   53 |     xp_init(options);
      |     ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/Xplugin.h:336:1: note: 'xp_init' has been explicitly marked deprecated here
  336 | XPLUGIN_VERSION_0
      | ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/Xplugin.h:96:27: note: expanded from macro 'XPLUGIN_VERSION_0'
   96 | #define XPLUGIN_VERSION_0 XPLUGIN_AVAILABILITY
      |                           ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/Xplugin.h:58:45: note: expanded from macro 'XPLUGIN_AVAILABILITY'
   58 | #define XPLUGIN_AVAILABILITY __attribute__((deprecated)) __attribute__((__visibility__("default")))
      |                                             ^
1 warning generated.
  OBJC     x-input.o
In file included from x-input.m:29:
In file included from ./quartz-wm.h:42:
../lib/dock-support.h:53:5: warning: 'xp_init' is deprecated [-Wdeprecated-declarations]
   53 |     xp_init(options);
      |     ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/Xplugin.h:336:1: note: 'xp_init' has been explicitly marked deprecated here
  336 | XPLUGIN_VERSION_0
      | ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/Xplugin.h:96:27: note: expanded from macro 'XPLUGIN_VERSION_0'
   96 | #define XPLUGIN_VERSION_0 XPLUGIN_AVAILABILITY
      |                           ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/Xplugin.h:58:45: note: expanded from macro 'XPLUGIN_AVAILABILITY'
   58 | #define XPLUGIN_AVAILABILITY __attribute__((deprecated)) __attribute__((__visibility__("default")))
      |                                             ^
In file included from x-input.m:41:
In file included from /nix/store/gpymvy93za5rgarnr26j6qmx7n13zb74-libxrandr-1.5.4-dev/include/X11/extensions/Xrandr.h:33:
In file included from /nix/store/8vwj8hw2hhdnymhrn5bxshpvra49361c-libxrender-0.9.12-dev/include/X11/extensions/Xrender.h:38:
/nix/store/w6fk2bna73phw9jfwgv8mgsfv1xqv2i6-xorgproto-2024.1/include/X11/extensions/render.h:31:14: error: typedef redefinition with different types ('XID' (aka 'unsigned long') vs 'struct Picture')
   31 | typedef XID             Picture;
      |                         ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/QD.framework/Headers/Quickdraw.h:191:41: note: previous definition is here
  191 | typedef struct Picture                  Picture;
      |                                         ^
x-input.m:231:21: warning: 'xp_dock_drag_end' is deprecated [-Wdeprecated-declarations]
  231 |                     qwm_dock_drag_end([w get_osx_id]);
      |                     ^
../lib/dock-support.h:45:27: note: expanded from macro 'qwm_dock_drag_end'
   45 | #define qwm_dock_drag_end xp_dock_drag_end
      |                           ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/Xplugin.h:788:1: note: 'xp_dock_drag_end' has been explicitly marked deprecated here
  788 | XPLUGIN_VERSION_5
      | ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/Xplugin.h:67:27: note: expanded from macro 'XPLUGIN_VERSION_5'
   67 | #define XPLUGIN_VERSION_5 XPLUGIN_AVAILABILITY
      |                           ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/Xplugin.h:58:45: note: expanded from macro 'XPLUGIN_AVAILABILITY'
   58 | #define XPLUGIN_AVAILABILITY __attribute__((deprecated)) __attribute__((__visibility__("default")))
      |                                             ^
x-input.m:324:21: warning: 'xp_dock_drag_end' is deprecated [-Wdeprecated-declarations]
  324 |                     qwm_dock_drag_end([w get_osx_id]);
      |                     ^
../lib/dock-support.h:45:27: note: expanded from macro 'qwm_dock_drag_end'
   45 | #define qwm_dock_drag_end xp_dock_drag_end
      |                           ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/Xplugin.h:788:1: note: 'xp_dock_drag_end' has been explicitly marked deprecated here
  788 | XPLUGIN_VERSION_5
      | ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/Xplugin.h:67:27: note: expanded from macro 'XPLUGIN_VERSION_5'
   67 | #define XPLUGIN_VERSION_5 XPLUGIN_AVAILABILITY
      |                           ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/Xplugin.h:58:45: note: expanded from macro 'XPLUGIN_AVAILABILITY'
   58 | #define XPLUGIN_AVAILABILITY __attribute__((deprecated)) __attribute__((__visibility__("default")))
      |                                             ^
x-input.m:341:17: warning: 'xp_dock_drag_begin' is deprecated [-Wdeprecated-declarations]
  341 |                 qwm_dock_drag_begin([w get_osx_id]);
      |                 ^
../lib/dock-support.h:44:29: note: expanded from macro 'qwm_dock_drag_begin'
   44 | #define qwm_dock_drag_begin xp_dock_drag_begin
      |                             ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/Xplugin.h:785:1: note: 'xp_dock_drag_begin' has been explicitly marked deprecated here
  785 | XPLUGIN_VERSION_5
      | ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/Xplugin.h:67:27: note: expanded from macro 'XPLUGIN_VERSION_5'
   67 | #define XPLUGIN_VERSION_5 XPLUGIN_AVAILABILITY
      |                           ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/Xplugin.h:58:45: note: expanded from macro 'XPLUGIN_AVAILABILITY'
   58 | #define XPLUGIN_AVAILABILITY __attribute__((deprecated)) __attribute__((__visibility__("default")))
      |                                             ^
x-input.m:605:17: warning: 'asl_log' is deprecated: first deprecated in macOS 10.12 - os_log(3) has replaced asl(3) [-Wdeprecated-declarations]
  605 |                 asl_log(aslc, NULL, ASL_LEVEL_WARNING, "XRRUpdateConfiguration failed.");
      |                 ^
/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/asl.h:586:5: note: 'asl_log' has been explicitly marked deprecated here
  586 | int asl_log(asl_object_t client, asl_object_t msg, int level, const char *format, ...) __printflike(4, 5) __not_tail_called __API_DEPRECATED("os_log(3) has replaced asl(3)", macosx(10.4,10.12), ios(2.0,10.0), watchos(2.0,3.0), tvos(9.0,10.0));
      |     ^
5 warnings and 1 error generated.
make[2]: *** [Makefile:483: x-input.o] Error 1
make[2]: Leaving directory '/nix/var/nix/builds/nix-33128-3728519769/quartz-wm/src'
make[1]: *** [Makefile:423: all-recursive] Error 1
make[1]: Leaving directory '/nix/var/nix/builds/nix-33128-3728519769/quartz-wm'
make: *** [Makefile:364: all] Error 2
error: Cannot build '/nix/store/8pk5iaccywa7zq3fpr9g2hscr8bf2b3x-quartz-wm-1.3.2.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/2qkz1jdy4rbzbll96gpbr9fzjbrlvxzn-quartz-wm-1.3.2
       Last 25 log lines:
       >       |                 ^
       > ../lib/dock-support.h:44:29: note: expanded from macro 'qwm_dock_drag_begin'
       >    44 | #define qwm_dock_drag_begin xp_dock_drag_begin
       >       |                             ^
       > /nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/Xplugin.h:785:1: note: 'xp_dock_drag_begin' has been explicitly marked deprecated here
       >   785 | XPLUGIN_VERSION_5
       >       | ^
       > /nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/Xplugin.h:67:27: note: expanded from macro 'XPLUGIN_VERSION_5'
       >    67 | #define XPLUGIN_VERSION_5 XPLUGIN_AVAILABILITY
       >       |                           ^
       > /nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/Xplugin.h:58:45: note: expanded from macro 'XPLUGIN_AVAILABILITY'
       >    58 | #define XPLUGIN_AVAILABILITY __attribute__((deprecated)) __attribute__((__visibility__("default")))
       >       |                                             ^
       > x-input.m:605:17: warning: 'asl_log' is deprecated: first deprecated in macOS 10.12 - os_log(3) has replaced asl(3) [-Wdeprecated-declarations]
       >   605 |                 asl_log(aslc, NULL, ASL_LEVEL_WARNING, "XRRUpdateConfiguration failed.");
       >       |                 ^
       > /nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/asl.h:586:5: note: 'asl_log' has been explicitly marked deprecated here
       >   586 | int asl_log(asl_object_t client, asl_object_t msg, int level, const char *format, ...) __printflike(4, 5) __not_tail_called __API_DEPRECATED("os_log(3) has replaced asl(3)", macosx(10.4,10.12), ios(2.0,10.0), watchos(2.0,3.0), tvos(9.0,10.0));
       >       |     ^
       > 5 warnings and 1 error generated.
       > make[2]: *** [Makefile:483: x-input.o] Error 1
       > make[2]: Leaving directory '/nix/var/nix/builds/nix-33128-3728519769/quartz-wm/src'
       > make[1]: *** [Makefile:423: all-recursive] Error 1
       > make[1]: Leaving directory '/nix/var/nix/builds/nix-33128-3728519769/quartz-wm'
       > make: *** [Makefile:364: all] Error 2
       For full logs, run:
         nix log /nix/store/8pk5iaccywa7zq3fpr9g2hscr8bf2b3x-quartz-wm-1.3.2.drv
error: Cannot build '/nix/store/655mhpv1ainkaiavbpqc01wqvqmp5k6m-xquartz-21.1.20.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/nqniycwkacvhzwyqvpxxi0dafvscpawi-xquartz-21.1.20
```

### Additional context

_No response_

### System metadata

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"darwin-25.11.tar.gz, home-manager-25.11.tar.gz, nixpkgs-25.11, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/nv55l28rva3j178szc989dv03zw1bh94-nixpkgs-25.11/nixpkgs`
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/479312
