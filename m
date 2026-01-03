From: "lorinder" <lorinder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rawtherapee: Crash on startup
Date: Sat, 03 Jan 2026 12:40:24 +0000
Message-ID: <475835.c3707028960@nixpkgs.nixlore.dev>
In-Reply-To: <475835@nixpkgs.nixlore.dev>
References: <475835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475835#issuecomment-3707028960
X-GitHub-Login: lorinder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, unfortunately that patch is pretty invasive.  The following more minimal patch mentioned in <https://github.com/RawTherapee/RawTherapee/issues/7443> avoids the crash for me, too:
```
--- a/rtengine/procparams.cc	2025-06-27 20:55:53.065487778 +0200
+++ b/rtengine/procparams.cc	2025-06-27 20:56:28.077191610 +0200
@@ -2713,7 +2713,7 @@
     labgridcieMx(0.),//
     labgridcieMy(0.),//
     aRendIntent(RI_RELATIVE),
-    outputProfile(options.rtSettings.srgb),
+    outputProfile("RTv4_sRGB"),
     outputIntent(RI_RELATIVE),
     outputBPC(true)
 {
```
That one is not merged.  It is not obvious to me what its drawbacks are relative to the other, bigger patch.

As for moving to a 5.13 prerelease, it seems that the rawtherapee developers plan on getting 5.13 out the door soon (i read "early 2026"), but at the moment there is no tag for a prerelease/RC yet.  So it would be necessary to take a somewhat arbitrary git revision if that was the route taken.
