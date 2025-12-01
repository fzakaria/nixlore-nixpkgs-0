From: "ItsShamed" <ItsShamed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/sddm: Unable to use other themes than breeze
Date: Mon, 01 Dec 2025 23:40:57 +0000
Message-ID: <434963.c3599450323@nixpkgs.nixlore.dev>
In-Reply-To: <434963@nixpkgs.nixlore.dev>
References: <434963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434963#issuecomment-3599450323
X-GitHub-Login: ItsShamed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My theory is that SDDM still expects `sddm-greeter` (QT5 variant), to be in its derivation if themes do not have the `QtVersion` variable set to 6 in their `metadata.desktop`[^1][^2]. Since #444954 dropped Qt5, there is no more `sddm-greeter` so themes which don't have `QtVersion` set to 6 will not work.

[^1]: https://github.com/sddm/sddm/blob/dfa5315fd600760f8f3abddf7fb704202ffb07b3/src/daemon/Greeter.cpp#L83-L87
[^2]: https://github.com/sddm/sddm/blob/dfa5315fd600760f8f3abddf7fb704202ffb07b3/src/common/ThemeMetadata.cpp#L64

Try another theme like `sddm-astronaut` to see if the theme appears correctly.
