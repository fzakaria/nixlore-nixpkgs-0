From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: kdePackages.plasma-pa
Date: Fri, 25 Sep 2026 21:27:01 +0000
Message-ID: <566869.c5839870593@nixpkgs.nixlore.dev>
In-Reply-To: <566869@nixpkgs.nixlore.dev>
References: <566869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566869#issuecomment-5839870593
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be some kind of self-reference, the `proxy` field on:
```qml
// SPDX-License-Identifier: GPL-2.0-only OR GPL-3.0-only OR LicenseRef-KDE-Accepted-GPL
// SPDX-FileCopyrightText: 2025 Harald Sitter <sitter@kde.org>

import QtQuick
import org.kde.plasma.private.volume

QtObject {
    id: kded

    readonly property DBusInterface iface: DBusInterface {
        name: "org.kde.kded6"
        path: "/modules/audioshortcutsservice"
        iface: "org.kde.plasma.audioshortcuts"
        proxy: kded
    }

    property bool contextConnected
    property bool contextAutoConnecting

    function reconnectContextAsync() {
        return new Promise((resolve, reject) => { iface.asyncCall("reconnectContext", {}, resolve, reject) })
    }
}
```
