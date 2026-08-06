From: "MacDefender" <MacDefender@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libgphoto2 (aarch64-darwin)
Date: Thu, 06 Aug 2026 04:28:07 +0000
Message-ID: <548457.c5200387973@nixpkgs.nixlore.dev>
In-Reply-To: <548457@nixpkgs.nixlore.dev>
References: <548457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548457#issuecomment-5200387973
X-GitHub-Login: MacDefender
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had the same issue and fixed it with an overlay module with the following content:
`final: prev: {
  libgphoto2 = prev.libgphoto2.overrideAttrs (old: {
    buildInputs = (old.buildInputs or []) ++ [ prev.gettext ];
  });
}`
