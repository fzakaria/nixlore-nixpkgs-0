From: "ggirol-rc" <ggirol-rc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: don't build with sanitizer on
Date: Mon, 07 Sep 2026 08:34:46 +0000
Message-ID: <546987.c5567771779@nixpkgs.nixlore.dev>
In-Reply-To: <546987@nixpkgs.nixlore.dev>
References: <546987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546987#issuecomment-5567771779
X-GitHub-Login: ggirol-rc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell none of [fedora](https://src.fedoraproject.org/rpms/qt6-qtwebengine/blob/rawhide/f/qt6-qtwebengine.spec) [debian](https://sources.debian.org/src/qt6-webengine/6.10.2%2Bdfsg-5/debian/rules) [arch](https://gitlab.archlinux.org/archlinux/packaging/packages/qt6-webengine/-/blob/main/PKGBUILD?ref_type=heads) enable sanitizer. The fact that in the upstream build files, sanitizers *disable* the flag `is_official_build` proves that upstream *does not* intend for builds with sanitizers to be shipped to end users. For these reasons I don't think this flag is required for security.
