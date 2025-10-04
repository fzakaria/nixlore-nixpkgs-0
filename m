From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_sdr-j-fm:_3.16-unstable-2023-12-07_=E2=86=92_3.?= =?utf-8?q?20-2025-10-07?=
Date: Sat, 04 Oct 2025 16:35:18 +0000
Message-ID: <448315.rc2404080394@nixpkgs.nixlore.dev>
In-Reply-To: <448315.rc2404077830@nixpkgs.nixlore.dev>
References: <448315@nixpkgs.nixlore.dev> <448315.rc2404077830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448315#discussion_r2404080394
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdr-j-fm/package.nix b/pkgs/by-name/sd/sdr-j-fm/package.nix
> @@ -3,41 +3,46 @@
> [...]
> -    rev = "8e3a67f8fbf72dd6968cbeb2e3d7d513fd107c71";
> -    hash = "sha256-l9WqfhDp2V01lhleYZqRpmyL1Ww+tJj10bjkMMlvyA0=";
> +    tag = finalAttrs.version;
> +    hash = "sha256-qNSmBVY1n5+DR9k1d+nY11gBrYS7Ah774R2FMgCR4ks=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt --replace-warn "Qt5::Widgets" "Qt5::Widgets Qt5::Xml"

Perhaps a bug in upstream, otherwise build fails with:
```sh
sdr-j-fm> [100%] Linking CXX executable fmreceiver-3.15
sdr-j-fm> /nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: /build/ccnGTER0.ltrans2.ltrans.o: in function `programList::saveTable()':
sdr-j-fm> <artificial>:(.text+0x8090): undefined reference to `QDomDocument::QDomDocument()'
sdr-j-fm> /nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: <artificial>:(.text+0x80c2): undefined reference to `QDomDocument::createElement(QString const&)'
sdr-j-fm> /nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: <artificial>:(.text+0x80f9): undefined reference to `QDomNode::appendChild(QDomNode const&)'
sdr-j-fm> /nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: <artificial>:(.text+0x8104): undefined reference to `QDomNode::~QDomNode()'
sdr-j-fm> /nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: <artificial>:(.text+0x8156): undefined reference to `QDomElement::setAttribute(QString const&, QString const&)'
sdr-j-fm> /nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: <artificial>:(.text+0x819a): undefined reference to `QDomElement::setAttribute(QString const&, QString const&)'
sdr-j-fm> /nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: <artificial>:(.text+0x81cd): undefined reference to `QDomNode::appendChild(QDomNode const&)'
sdr-j-fm> /nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: <artificial>:(.text+0x81d5): undefined reference to `QDomNode::~QDomNode()'
sdr-j-fm> /nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: <artificial>:(.text+0x81dd): undefined reference to `QDomNode::~QDomNode()'
sdr-j-fm> /nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: <artificial>:(.text+0x82c9): undefined reference to `QDomDocument::createElement(QString const&)'
sdr-j-fm> /nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: <artificial>:(.text+0x8390): undefined reference to `QDomDocument::toString(int) const'
sdr-j-fm> /nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: <artificial>:(.text+0x83d8): undefined reference to `QDomNode::~QDomNode()'
sdr-j-fm> /nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: <artificial>:(.text+0x83e4): undefined reference to `QDomDocument::~QDomDocument()'
sdr-j-fm> /nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: /build/ccnGTER0.ltrans2.ltrans.o: in function `programList::loadTable()':
sdr-j-fm> <artificial>:(.text+0x8529): undefined reference to `QDomDocument::QDomDocument()'
sdr-j-fm> /nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: <artificial>:(.text+0x8542): undefined reference to `QDomDocument::setContent(QIODevice*, QString*, int*, int*)'
sdr-j-fm> /nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: <artificial>:(.text+0x8566): undefined reference to `QDomDocument::documentElement() const'
sdr-j-fm> /nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: <artificial>:(.text+0x8591): undefined reference to `QDomNode::firstChildElement(QString const&) const'
sdr-j-fm> /nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: <artificial>:(.text+0x85c4): undefined reference to `QDomNode::isNull() const'
sdr-j-fm> /nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: <artificial>:(.text+0x8600): undefined reference to `QDomElement::attribute(QString const&, QString const&) const'
sdr-j-fm> /nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: <artificial>:(.text+0x8677): undefined reference to `QDomElement::attribute(QString const&, QString const&) const'
sdr-j-fm> /nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: <artificial>:(.text+0x8730): undefined reference to `QDomNode::nextSiblingElement(QString const&) const'
sdr-j-fm> /nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: <artificial>:(.text+0x873b): undefined reference to `QDomElement::operator=(QDomElement const&)'
sdr-j-fm> /nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: <artificial>:(.text+0x8743): undefined reference to `QDomNode::~QDomNode()'
sdr-j-fm> /nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: <artificial>:(.text+0x878c): undefined reference to `QDomNode::~QDomNode()'
sdr-j-fm> /nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: <artificial>:(.text+0x87a8): undefined reference to `QDomNode::~QDomNode()'
sdr-j-fm> /nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: <artificial>:(.text+0x87b4): undefined reference to `QDomDocument::~QDomDocument()'
sdr-j-fm> /nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: /build/ccnGTER0.ltrans2.ltrans.o: in function `programList::saveTable() [clone .cold]':
sdr-j-fm> <artificial>:(.text.unlikely+0xf51): undefined reference to `QDomDocument::~QDomDocument()'
sdr-j-fm> /nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: <artificial>:(.text.unlikely+0xf8f): undefined reference to `QDomNode::~QDomNode()'
sdr-j-fm> /nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: <artificial>:(.text.unlikely+0xfa4): undefined reference to `QDomNode::~QDomNode()'
sdr-j-fm> /nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: /build/ccnGTER0.ltrans2.ltrans.o: in function `programList::loadTable() [clone .cold]':
sdr-j-fm> <artificial>:(.text.unlikely+0x1008): undefined reference to `QDomNode::~QDomNode()'
sdr-j-fm> /nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: <artificial>:(.text.unlikely+0x1014): undefined reference to `QDomDocument::~QDomDocument()'
sdr-j-fm> /nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: <artificial>:(.text.unlikely+0x1054): undefined reference to `QDomNode::~QDomNode()'
sdr-j-fm> /nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: <artificial>:(.text.unlikely+0x1088): undefined reference to `QDomNode::~QDomNode()'
sdr-j-fm> collect2: error: ld returned 1 exit status
sdr-j-fm> make[2]: *** [CMakeFiles/fmreceiver-3.15.dir/build.make:1597: fmreceiver-3.15] Error 1
sdr-j-fm> make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/fmreceiver-3.15.dir/all] Error 2
sdr-j-fm> make: *** [Makefile:136: all] Error 2
```
