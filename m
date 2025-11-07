From: "DzmingLi" <DzmingLi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wemeet: 3.19.2.400 -> 3.26.10.400
Date: Fri, 07 Nov 2025 07:52:54 +0000
Message-ID: <458022.c3501161319@nixpkgs.nixlore.dev>
In-Reply-To: <458022@nixpkgs.nixlore.dev>
References: <458022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458022#issuecomment-3501161319
X-GitHub-Login: DzmingLi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  Thanks for updating to 3.26.10.400! I tested the latest version and found that **native 
  Wayland mode still crashes** with SIGSEGV.

  ### Environment
  - NixOS with Wayland session
  - PipeWire audio backend
  - wemeet version: 3.26.10.400 (from this PR) using native wayland

  ### Crash Details

  **Logs:**
  wemeet:WemeetSatrt
  Failed to create variant from json
  [... XNN initialization ...]
  MicButtonQTView::OnViewStatefulChanged():btn_title:选择音频
  fish: Job 1, 'wemeet' terminated by signal SIGSEGV (Address boundary error)

  **Stack trace (from coredumpctl):**
  Stack trace of thread 1403612:
  #0  0x00007f3316e41160 _XGetRequest (libX11.so.6 + 0x41160)
  #1  0x00007f3316e38c76 XSetInputFocus (libX11.so.6 + 0x38c76)
  #2  0x00007f330e2639a7 _ZN7x_utils19SetWindowInputFocusEPK7QWidget (libui_framework.so +
   0x639a7)
  #3  0x00007f330ce7d582 _ZN10WMQtUiUtil10ShowWindowEP7QWidgetb (libqt_util.so + 0x7d582)
  #4  0x00007f3312341da7 n/a (libwemeet_migration.so + 0x341da7)

  ### Root Cause

  The crash occurs when wemeet tries to call X11's `XSetInputFocus()` during audio device
  initialization in pure Wayland mode. Since there's no valid X11 display connection in
  native Wayland, the call to `_XGetRequest` inside `XSetInputFocus` causes a segmentation
   fault.

  ### Proposed Solution

  I've created a fix using an LD_PRELOAD library that intercepts `XSetInputFocus()` in 
  Wayland mode. I have submitted a follow-up PR #459399  to resolve this issue.
