From: "bobberb" <bobberb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ortie: init at 2.1.0
Date: Wed, 12 Aug 2026 18:49:53 +0000
Message-ID: <551635.c5271294645@nixpkgs.nixlore.dev>
In-Reply-To: <551635@nixpkgs.nixlore.dev>
References: <551635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551635#issuecomment-5271294645
X-GitHub-Login: bobberb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


  Both fixed, thanks.

  Nitpick: meta.changelog now points at blob/master, so it drifts off whatever version is packaged. It was
  v${version} before, and himalaya uses that too. 
  
  ```

  rustPlatform.buildRustPackage (finalAttrs: {
    pname = "ortie";
    version = "2.1.0";

    src = fetchFromGitHub {
      owner = "pimalaya";
      repo = "ortie";
      rev = "v${finalAttrs.version}";
      hash = "sha256-5KRXPIDYBfF/2fNnrJur8WdfLYvgtJWlTWA7YD8yYWg=";
    };

    meta.changelog = "https://github.com/pimalaya/ortie/blob/v${finalAttrs.version}/CHANGELOG.md";
  })
```

LGTM
