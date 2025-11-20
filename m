From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: kdePackages.kirigami
Date: Thu, 20 Nov 2025 21:15:48 +0000
Message-ID: <450720.c3560077972@nixpkgs.nixlore.dev>
In-Reply-To: <450720@nixpkgs.nixlore.dev>
References: <450720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450720#issuecomment-3560077972
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is caused by Qt's QML AOT compiler `qmlcachegen` generating inconsistent symbol tables across rebuilds.  We have to disable QML cachegen using the cmake flag`-DQT_QML_NO_CACHEGEN=TRUE`.

Looks like when it encounters `Math.floor()`, it sometimes optimizes it to use the C standard library `floor()` function, but not always.

See related: https://bugreports.qt.io/browse/QTBUG-121643 https://bugreports.qt.io/browse/QTBUG-115159

Possibly related: #458839
