From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.httplib2: use cacert bundle instead of vendored CA file
Date: Thu, 22 Oct 2026 01:27:39 +0000
Message-ID: <577080.c6330444646@nixpkgs.nixlore.dev>
In-Reply-To: <577080@nixpkgs.nixlore.dev>
References: <577080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577080#issuecomment-6330444646
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/489081 's approach is to be preferred over this one, as `rm` would fail if cacerts.txt is not in that location, while `ln -sf` would not. Also doing this in postPatch would cause the resulting package still carry a copy of the certificate, while doing it in postFixup result in the cert file being a proper symlink, allowing for `replaceDependencies` to work.
