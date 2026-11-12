From: "neumantm" <neumantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: opencode
Date: Thu, 12 Nov 2026 14:12:48 +0000
Message-ID: <587196.c6825965823@nixpkgs.nixlore.dev>
In-Reply-To: <587196@nixpkgs.nixlore.dev>
References: <587196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587196#issuecomment-6825965823
X-GitHub-Login: neumantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can solve this locally by overwriting the build phase:

```
pkgs.opencode.overrideAttrs (prev: {
  node_modules = prev.node_modules.overrideAttrs (nm: {
    buildPhase = ''
      export NODE_EXTRA_CA_CERTS="$NIX_SSL_CERT_FILE"
    ''
    + nm.buildPhase;
  });
});
```

Maybe we could add the export to the definition in nixpkgs?
