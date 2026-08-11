From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Tue, 11 Aug 2026 13:46:24 +0000
Message-ID: <524420.r4906848680@nixpkgs.nixlore.dev>
In-Reply-To: <524420@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#pullrequestreview-4906848680
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm not sure if the nixpkgs bot will automatically detect when updates occur with the tags both components are using. If it doesn't, we'll want to include something like this:

``` nix
passthru.updateScript = nix-update-script {
  extraArgs = [
    "--version-regex"
    "^v(.*-beta.*)$"
  ];
};
```

Once 'full releases' occur, we can remove this snippet.
