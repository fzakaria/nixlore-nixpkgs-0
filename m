From: "an1nf" <an1nf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deluge: use standard-pkg-resources
Date: Thu, 30 Jul 2026 02:47:54 +0000
Message-ID: <546761.c5125792155@nixpkgs.nixlore.dev>
In-Reply-To: <546761@nixpkgs.nixlore.dev>
References: <546761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546761#issuecomment-5125792155
X-GitHub-Login: an1nf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Make an upstream PR that replaces pkg_resources with importlib.metadata and vendor that patch in Nixpkgs.

`pkg_resources` here isn't a simple API swap: `.egg` is deluge's actual third-party plugin format, and `importlib.metadata` doesn't support `.egg`. Migrating means deluge changing its plugin distribution format. An upstream decision, not a patch. I'd like to move forward with the `setuptools_80` pin.
