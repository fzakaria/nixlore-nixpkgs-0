From: "scarlet-storm" <scarlet-storm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curl: c-ares support breaks darwin sandbox
Date: Mon, 17 Nov 2025 17:21:52 +0000
Message-ID: <462625.c3543040772@nixpkgs.nixlore.dev>
In-Reply-To: <462625@nixpkgs.nixlore.dev>
References: <462625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462625#issuecomment-3543040772
X-GitHub-Login: scarlet-storm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just checked the builds for other distributions (Debian, Fedora & Arch). They don't seem to be enabling ares on the default curl build. Since curl is used as buildInput for many derivations, I think we should revert the PR. It looks like curlFull is used as buildInput only for couple of packages chiaki & ladybird. But chiaki would probably  depend on mdns. I suggest creating a separate `curl-ares` package instead of modifying the existing curl package.
Ref.
https://tracker.debian.org/media/packages/c/curl/rules-8.17.0-2
https://src.fedoraproject.org/rpms/curl/blob/rawhide/f/curl.spec
https://gitlab.archlinux.org/archlinux/packaging/packages/curl/-/blob/main/PKGBUILD
