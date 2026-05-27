From: "cxandru" <cxandru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: SSO hangs
Date: Wed, 27 May 2026 13:46:07 +0000
Message-ID: <524832.c4555093468@nixpkgs.nixlore.dev>
In-Reply-To: <524832@nixpkgs.nixlore.dev>
References: <524832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524832#issuecomment-4555093468
X-GitHub-Login: cxandru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Identified the cause after some debugging: Running `zoom` with `QT_DEBUG_PLUGINS=1` reveals the true culprit: a missing `libxcb-util`:
```
qt.core.plugin.factoryloader: Got keys from plugin meta data QList("minimal")
qt.core.plugin.factoryloader: checking directory path "/opt/zoom/platforms" ...
qt.core.library: "/opt/zoom/Qt/plugins/platforms/libqxcb.so" cannot load: Cannot load library /opt/zoom/Qt/plugins/platforms/libqxcb.so: libxcb-util.so.1: cannot open shared object file: No such file or directory
qt.core.plugin.loader: QLibraryPrivate::loadPlugin failed on "/opt/zoom/Qt/plugins/platforms/libqxcb.so" : "Cannot load library /opt/zoom/Qt/plugins/platforms/libqxcb.so: libxcb-util.so.1: cannot open shared object file: No such file or directory"
qt.qpa.plugin: From 6.5.0, xcb-cursor0 or libxcb-cursor0 is needed to load the Qt xcb platform plugin.
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
```
