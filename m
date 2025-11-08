From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp: 3.0.4 -> 3.0.6
Date: Sat, 08 Nov 2025 10:08:11 +0000
Message-ID: <459702.c3506362681@nixpkgs.nixlore.dev>
In-Reply-To: <459702@nixpkgs.nixlore.dev>
References: <459702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459702#issuecomment-3506362681
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I have some weird failures in tests, GIMP seems to be running fine if I build it without the tests. Could you please take a look? I'm guessing you are going to be more efficient than me to identify the issue.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 459702`
Commit: `42dc4118efb4b128e3c37e25f2f33aeabbbbb702`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- gimp (gimpPlugins.gimp)
- gimp-with-plugins
- gimp.dev (gimpPlugins.gimp.dev)
- gimp.devdoc (gimpPlugins.gimp.devdoc)
- gimpPlugins.gmic
- gimpPlugins.lightning

---

Error logs: `x86_64-linux`

gimp
<pre>16/20 gimp:libgimp+python3 / selection-float         OK             14.21s
[17-20/20] 🌖 gimp:libgimp+C / image                                14s
17/20 gimp:libgimp+C / export-options                OK             14.28s
[18-20/20] 🌗 gimp:libgimp+C / image                                14s
18/20 gimp:libgimp+C / image                         OK             14.31s
[19-20/20] 🌘 gimp:libgimp+python3 / image                          14s
19/20 gimp:libgimp+python3 / image                   OK             14.34s
[20/20] 🌑 gimp:libgimp+C / unit                                    14s
20/20 gimp:libgimp+C / unit                          OK             14.29s

Summary of Failures:

 3/20 gimp:app / save-and-export             FAIL            5.03s   (exit status 133 or signal 5 SIGTRAP)
 4/20 gimp:app / single-window-mode          FAIL            5.25s   (exit status 133 or signal 5 SIGTRAP)
 5/20 gimp:app / ui                          FAIL            5.18s   (exit status 133 or signal 5 SIGTRAP)

Ok:                17
Fail:              3

Full log written to /build/gimp-3.0.6/build/meson-logs/testlog.txt</pre>
