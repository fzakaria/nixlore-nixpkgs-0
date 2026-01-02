From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/mediawiki: users systematically logged out when settings are updated
Date: Fri, 02 Jan 2026 19:28:28 +0000
Message-ID: <476338.c3706082077@nixpkgs.nixlore.dev>
In-Reply-To: <476338@nixpkgs.nixlore.dev>
References: <476338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476338#issuecomment-3706082077
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Side note:
apcu should likely be enabled by default. Just adding
```nix
phpPackage = pkgs.php83.buildEnv {
  extensions = { enabled, all }: enabled ++ [ all.apcu all.igbinary ];
};
```

and ``$wgMainCacheType = CACHE_ACCEL;`` doubled the thoughtput of the main page (as measured by wrk).
