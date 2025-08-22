From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [Backport release-25.05] freecad: 1.0.1 -> 1.0.2, various fixes
Date: Fri, 22 Aug 2025 17:56:06 +0000
Message-ID: <434327.c3215169052@nixpkgs.nixlore.dev>
In-Reply-To: <434327@nixpkgs.nixlore.dev>
References: <434327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434327#issuecomment-3215169052
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the qt6 package is giving me issues...
Log:
```
FreeCAD 1.0.1, Libs: 1.0.1RUnknown
(C) 2001-2025 FreeCAD contributors
FreeCAD is free and open-source software licensed under the terms of LGPL2+ license.

QOpenGLWidget is not supported on this platform.
QObject::disconnect: wildcard call disconnects from destroyed signal of QObject::139803890106688
QRhiGles2: Failed to create temporary context
QRhiGles2: Failed to create context
Failed to create QRhi for QBackingStoreRhiSupport
QOpenGLWidget: Failed to create context
```

It then just outright refuses to start. `strace` reveals its stuck indefinitely on `ppoll` and never actually gets anywhere. Not sure what is actually wrong here, but something isn't right yet.
