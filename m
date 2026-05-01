From: "Anseryde" <Anseryde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita: font selection menu in krita text tool menu not working
Date: Fri, 01 May 2026 04:12:03 +0000
Message-ID: <513984.c4357759949@nixpkgs.nixlore.dev>
In-Reply-To: <513984@nixpkgs.nixlore.dev>
References: <513984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513984#issuecomment-4357759949
X-GitHub-Login: Anseryde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sifmelcara I added more swap and built it. Can confirm the font selection menu now opens, but setting the font doesn't actually get applied most of the time.

This issue has never occurred on the krita appimage for either 6.0.0 or the 6.1.0 pre-alpha for me, for the record.

Other font properties such as italicisation, bolding, and font size get applied instantly, but the font family and selection doesn't.

Relevant part of terminal output when running krita nix package based on latest git below:
```
krita.lib.pigment: Lcms2 error:  5 Couldn't allocate 0 bytes for profile
krita.lib.pigment: Lcms2 error:  5 Couldn't allocate 0 bytes for profile
krita.lib.pigment: Lcms2 error:  5 Couldn't allocate 0 bytes for profile
krita.lib.pigment: Lcms2 error:  5 Couldn't allocate 0 bytes for profile
QObject::disconnect: wildcard call disconnects from destroyed signal of KisAction::view_toggle_painting_assistants
QObject::disconnect: wildcard call disconnects from destroyed signal of KisAction::view_toggle_assistant_previews
QObject::disconnect: wildcard call disconnects from destroyed signal of KToggleAction::mirror_canvas
QObject::disconnect: wildcard call disconnects from destroyed signal of KToggleAction::mirror_canvas_around_cursor
QObject::disconnect: wildcard call disconnects from destroyed signal of KToggleAction::mirror_canvas_around_canvas
qt.xkb.compose: failed to create compose table
krita.lib.pigment: Lcms2 error:  5 Couldn't allocate 0 bytes for profile
krita.lib.pigment: Lcms2 error:  5 Couldn't allocate 0 bytes for profile
QObject::disconnect: wildcard call disconnects from destroyed signal of KisImage::UI_Shard_Icon
QObject::disconnect: wildcard call disconnects from destroyed signal of KisAction::view_toggle_painting_assistants
QObject::disconnect: wildcard call disconnects from destroyed signal of KisAction::view_toggle_assistant_previews
QObject::disconnect: wildcard call disconnects from destroyed signal of KisResourceItemChooser::unnamed
QObject::disconnect: wildcard call disconnects from destroyed signal of KisResourceItemChooser::unnamed
qrc:/SvgTextToolOptions.qml:248: TypeError: Cannot read property 'textType' of null
qrc:/SvgTextToolOptions.qml:42: TypeError: Cannot read property 'optionsModel' of null
qrc:/SvgTextToolOptions.qml:336: TypeError: Cannot read property 'showLineDebug' of null
qrc:/SvgTextToolOptions.qml:341: TypeError: Cannot read property 'showDebug' of null
qrc:/SvgTextToolOptions.qml:326: TypeError: Cannot read property 'showCharacterDebug' of null
qrc:/SvgTextToolOptions.qml:331: TypeError: Cannot read property 'showDebug' of null
qrc:/SvgTextToolOptions.qml:320: TypeError: Cannot read property 'showDebug' of null
qrc:/SvgTextToolOptions.qml:316: TypeError: Cannot read property 'showDebug' of null
qrc:/SvgTextToolOptions.qml:123: TypeError: Cannot read property 'showTextPropertyButton' of null
qrc:/SvgTextToolOptions.qml:74: TypeError: Cannot read property 'optionsModel' of null
QObject::disconnect: wildcard call disconnects from destroyed signal of KisImage::UI_Shard_Icon
krita.lib.pigment: Lcms2 error:  5 Couldn't allocate 0 bytes for profile
krita.lib.pigment: Lcms2 error:  5 Couldn't allocate 0 bytes for profile
QObject::disconnect: wildcard call disconnects from destroyed signal of QTimer::unnamed
krita.lib.pigment: Lcms2 error:  5 Couldn't allocate 0 bytes for profile
krita.lib.pigment: Lcms2 error:  5 Couldn't allocate 0 bytes for profile
QObject::disconnect: wildcard call disconnects from destroyed signal of KisAction::view_toggle_painting_assistants
QObject::disconnect: wildcard call disconnects from destroyed signal of KisAction::view_toggle_assistant_previews
QObject::disconnect: wildcard call disconnects from destroyed signal of KToggleAction::mirror_canvas
QObject::disconnect: wildcard call disconnects from destroyed signal of KToggleAction::mirror_canvas_around_cursor
QObject::disconnect: wildcard call disconnects from destroyed signal of KToggleAction::mirror_canvas_around_canvas
KoRTree::insert boundingBox isNull setting size to QSizeF(0, 0)
KoRTree::insert boundingBox isNull setting size to QSizeF(0, 0)
KoRTree::insert boundingBox isNull setting size to QSizeF(0, 0)
```
https://github.com/user-attachments/assets/06367d2a-7ae6-486e-b5a0-bbb2b07b8ed5
