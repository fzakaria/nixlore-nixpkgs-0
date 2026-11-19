From: "bear-dev" <bear-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] orca-slicer: 2.4.2 -> 2.5.3
Date: Thu, 19 Nov 2026 01:53:49 +0000
Message-ID: <588520.c6997262101@nixpkgs.nixlore.dev>
In-Reply-To: <588520@nixpkgs.nixlore.dev>
References: <588520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588520#issuecomment-6997262101
X-GitHub-Login: bear-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found an issue that affects OrcaSlicer 2.5.1 with wxWidgets 3.3.4, although this regression was reported against 3.3.5 (https://github.com/wxWidgets/wxWidgets/issues/27215). I'm not sure why the earlier 3.3.4 is affected, but both "Send print job" ("Print plate" button) and "Send to Printer storage" ("Send" button) dialog windows open only once. Clicking either button again appears to do nothing, the dialog windows never appear.

This patch fixes the issue in my build. See https://github.com/FirelightFlagboy/nixpkgs/pull/1:
```
--- a/src/gtk/dialog.cpp
+++ b/src/gtk/dialog.cpp
@@ -159,6 +159,7 @@

     m_modalShowing = true;

+    SetReturnCode(0);
     Show( true );

     // Prevent the widget from being destroyed if the user closes the window.
```
