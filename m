From: "aware70" <aware70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages.maplibre-native-qt: fix build with Qt 6.10
Date: Sat, 08 Nov 2025 22:23:18 +0000
Message-ID: <456271.c3507053303@nixpkgs.nixlore.dev>
In-Reply-To: <456271@nixpkgs.nixlore.dev>
References: <456271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456271#issuecomment-3507053303
X-GitHub-Login: aware70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered this while working on: https://github.com/NixOS/nixpkgs/pull/454201; that package uses a vendored version of this and was also broken by the Qt 6.10 upgrade.

The particular error you have now can be worked around by adding `-DQT_NO_USE_NODISCARD_FILE_OPEN` to `CXXFLAGS` as is done in that PR. Perhaps upstream will have a better idea on how to modify the code at issue.
