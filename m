From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cava: 0.10.7 -> 1.0.0
Date: Wed, 05 Aug 2026 19:10:47 +0000
Message-ID: <531480.c5196190857@nixpkgs.nixlore.dev>
In-Reply-To: <531480@nixpkgs.nixlore.dev>
References: <531480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531480#issuecomment-5196190857
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 531480`
Commit: `824e70bee395e096eff27ef2472b8fe20a2623ae`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- cava
- cavalcade
- cavalier
- cavasik
- kurve

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- cava
- cavalcade
- cavalier
- cavasik
- kurve

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- cava
- cavalcade
- cavasik

---

cava
<pre>input/coreaudio_tap.m:277:9: error: &#x27;AudioHardwareDestroyProcessTap&#x27; is only available on macOS 14.2 or newer [-Werror,-Wunguarded-availability-new]
  277 |         AudioHardwareDestroyProcessTap(state-&gt;tap_id);
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/vhgvw78l3ziv7kgrbnrfbb8j37112bxk-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardwareTapping.h:54:1: note: &#x27;AudioHardwareDestroyProcessTap&#x27; has been marked as being introduced in macOS 14.2 here, but the deployment target is macOS 14.0.0
   54 | AudioHardwareDestroyProcessTap(AudioObjectID inTapID)                                       API_AVAILABLE(macos(14.2)) API_UNAVAILABLE(ios, watchos, tvos);
      | ^
input/coreaudio_tap.m:277:9: note: enclose &#x27;AudioHardwareDestroyProcessTap&#x27; in an @available check to silence this warning
  277 |         AudioHardwareDestroyProcessTap(state-&gt;tap_id);
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
input/coreaudio_tap.m:312:27: error: &#x27;AudioHardwareCreateProcessTap&#x27; is only available on macOS 14.2 or newer [-Werror,-Wunguarded-availability-new]
  312 |         OSStatus status = AudioHardwareCreateProcessTap(tap, &amp;state.tap_id);
      |                           ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/vhgvw78l3ziv7kgrbnrfbb8j37112bxk-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardwareTapping.h:43:1: note: &#x27;AudioHardwareCreateProcessTap&#x27; has been marked as being introduced in macOS 14.2 here, but the deployment target is macOS 14.0.0
   43 | AudioHardwareCreateProcessTap(CATapDescription* inDescription,
      | ^
input/coreaudio_tap.m:312:27: note: enclose &#x27;AudioHardwareCreateProcessTap&#x27; in an @available check to silence this warning
  312 |         OSStatus status = AudioHardwareCreateProcessTap(tap, &amp;state.tap_id);
      |                           ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
2 errors generated.
make: *** [Makefile:1019: input/cava-coreaudio_tap.o] Error 1</pre>
