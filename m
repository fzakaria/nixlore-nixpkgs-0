From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] craft-fonts: init at 0.1.0
Date: Mon, 12 Oct 2026 21:17:22 +0000
Message-ID: <572622.r5496028566@nixpkgs.nixlore.dev>
In-Reply-To: <572622@nixpkgs.nixlore.dev>
References: <572622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572622#pullrequestreview-5496028566
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Good catch on including the ofl licence, but upstream does also have Apache 2 and MIT licenses.

So it should be:

```nix
license =
      with lib.licenses;
      AND [
        (OR [
          mit
          asl20
        ])
        ofl
      ];
```

(A quick search in upstream did not reveal any references to cc0 or publicDomain, which is also referenced for example in wordcraft)
