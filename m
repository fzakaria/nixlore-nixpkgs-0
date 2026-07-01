From: "Lippiece" <Lippiece@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rimsort: 1.0.76 -> 1.14.1, remove weirdrock from maintainers
Date: Wed, 01 Jul 2026 21:59:13 +0000
Message-ID: <528328.c4860365774@nixpkgs.nixlore.dev>
In-Reply-To: <528328@nixpkgs.nixlore.dev>
References: <528328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528328#issuecomment-4860365774
X-GitHub-Login: Lippiece
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be because the system uses Qt 6.11, which has breaking changes in private APIs. Example when I try to run it with `xcb`:
> qt.core.plugin.loader: QLibraryPrivate::loadPlugin failed on "/nix/store/b1zm7dq5gf2593fmk575wgr0nvr2ngld-qtbase-6.11.1/lib/qt-6/plugins/platforms/libqxcb.so" : "Cannot load library /nix/store/b1zm7dq5gf2593fmk575wgr0nvr2ngld-qtbase-6.11.1/lib/qt-6/plugins/platforms/libqxcb.so: /nix/store/b1zm7dq5gf2593fmk575wgr0nvr2ngld-qtbase-6.11.1/lib/qt-6/plugins/platforms/../../../libQt6XcbQpa.so.6: undefined symbol: _ZN14QObjectPrivateC2E16QtPrivate_6_11_1, version Qt_6_PRIVATE_API"

Any way to make it use the previous Qt?
