From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zotero-beta: 7.0.0-beta.111+b4f6c050e -> 8.0-beta.20+1233fd5a7
Date: Sat, 20 Dec 2025 00:22:31 +0000
Message-ID: <472322.c3677072138@nixpkgs.nixlore.dev>
In-Reply-To: <472322@nixpkgs.nixlore.dev>
References: <472322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472322#issuecomment-3677072138
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt
do you think it is reasonable we do
```
patchelf --add-rpath ${lib.makeLibraryPath [ libGL pciutils ]} $out/lib/firefox/glxtest
```
in buildMozillaMach since libGL and libpci are required/dlopened at runtime by glxtest.
