From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jellyfin-media-player: 1.12.0 -> ???
Date: Tue, 02 Dec 2025 10:36:39 +0000
Message-ID: <465340.c3601355884@nixpkgs.nixlore.dev>
In-Reply-To: <465340@nixpkgs.nixlore.dev>
References: <465340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465340#issuecomment-3601355884
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the source code the error is coming from: https://github.com/jellyfin/jellyfin-media-player/blob/107ab1affcb6d3525a6071ec46c11ca256f448a2/src/main.cpp#L317 , 

After reading the signal associated doc, https://doc.qt.io/qt-6/qqmlapplicationengine.html#objectCreated, it seems like this error is triggered after the app fails to parse the QML file, [`qrc:/ui/webview.qml`](https://github.com/jellyfin/jellyfin-media-player/blob/107ab1affcb6d3525a6071ec46c11ca256f448a2/src/main.cpp#L385). 

We don't get a super chatty error message: we don't get anything interesting aside from a null pointer to check against. So it's unclear where the failure is coming from (missing QML file? missing ressource file? issue in the QML itself?)

The base QML assets (`/nix/store/r4siyqx45fc4839rsj6gr3f7jw1zfz5m-qtwayland-6.10.1/lib/qt-6/qml`) are injected through the wrapper. So, it's to be expected that directly running `./result/bin/.jellyfinmediaplayer-wrapped` fails with this error. It does as well on my system.

However, seeing that fail with the wrapped version confuses me.
