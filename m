From: "PlasmaPower" <PlasmaPower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easyeffects: 7.2.5 -> 8.0.3
Date: Wed, 12 Nov 2025 03:10:38 +0000
Message-ID: <460185.c3519700621@nixpkgs.nixlore.dev>
In-Reply-To: <460185@nixpkgs.nixlore.dev>
References: <460185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460185#issuecomment-3519700621
X-GitHub-Login: PlasmaPower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I must have accidentally re-added the patch while working on that, yeah it doesn't seem to fix the issue. Looking into this more I don't think there's a good fix here outside of adding a lot of nixpkgs infrastructure for this. extra-cmake-modules ecm_find_qmlmodule only looks in two directories for qml dependencies, and it ignores QML_IMPORT_PATH so there's no way to specify a list of places to look for qml deps. That means we'd either need to patch extra-cmake-modules or build a composite of all the qml deps and use that (e.g. with something like symlinkJoin).

It seems like ecm_find_qmlmodules isn't used much with REQUIRED in the first place. Here's a github codesearch for that: https://github.com/search?q=%2Fecm_find_qmlmodule.*REQUIRED%2F&type=code . Almost all the results are people patching it out like this lol. I think for now, patch it out, but maybe I'll work on a proper solution after this is merged.
