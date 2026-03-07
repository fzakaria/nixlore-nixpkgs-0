From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] lomiri-qt6: init
Date: Sat, 07 Mar 2026 17:27:30 +0000
Message-ID: <467662.c4016978845@nixpkgs.nixlore.dev>
In-Reply-To: <467662@nixpkgs.nixlore.dev>
References: <467662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467662#issuecomment-4016978845
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The segfault is 50% an upstream issue in Qt (it prolly shouldn't segfault, https://qt-project.atlassian.net/browse/QTBUG-140919?focusedCommentId=2151276) and 50% an issue in lomiri-ui-toolkit (it shouldn't mess with the QML type loader's config while the loader is still running, https://gitlab.com/ubports/development/core/lomiri-ui-toolkit/-/issues/66).

Working around this for now by patching out mid-loading QML import path additions in the Qt6 build of LUITK. Qt6 Morph starts now and seems usable (sans known issues). Theming should be borked by this, but I'm willing to just accept that for now - doesn't seem to affect Morph that much.

https://github.com/user-attachments/assets/4c14484a-2610-4f35-ac64-b4bc6805f60c

I'll keep the Qt5 Morph derivation around for now - I could prolly still use it for checking differences for upstream migration work. @LordGrimmauld feel free to turn its entry in `/pkgs/desktops/lomiri/default.nix` into a `throw` when it's time to drop `qt5.qtwebengine` for good.

Edit: Was working on fixing this upstream, but got sniped. https://gitlab.com/ubports/development/core/lomiri-ui-toolkit/-/merge_requests/112 will fix the segfault. After the next LUITK release & bump, things should be fine.
