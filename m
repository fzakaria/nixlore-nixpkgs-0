From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: samba: nmbd crashes on startup
Date: Mon, 30 Mar 2026 16:12:38 +0000
Message-ID: <502964.c4156255524@nixpkgs.nixlore.dev>
In-Reply-To: <502964@nixpkgs.nixlore.dev>
References: <502964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502964#issuecomment-4156255524
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change from #504784 fixes things for me too:

```nix
services.samba.package = pkgs.samba.overrideAttrs (_: {hardeningDisable = [ "strictflexarrays1" ];});
```

How soon might #504784 be ready for merging?
