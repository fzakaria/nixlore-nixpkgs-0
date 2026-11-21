From: "sachin-sankar" <sachin-sankar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] usdb-syncer: init at 0.26.0
Date: Sat, 21 Nov 2026 18:06:57 +0000
Message-ID: <591384.rc4654216694@nixpkgs.nixlore.dev>
In-Reply-To: <591384.patch.f0a5c5e3f58a@nixpkgs.nixlore.dev>
References: <591384@nixpkgs.nixlore.dev> <591384.patch.f0a5c5e3f58a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591384#discussion_r4654216694
X-GitHub-Login: sachin-sankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/usdb-syncer/package.nix b/pkgs/by-name/us/usdb-syncer/package.nix

Add pytests from upstream, i suggest the following
```nix
  nativeCheckInputs = with python3Packages; [
    pytestCheckHook
    defusedxml
  ];

  disabledTestPaths = [
    # Inspects icon files in the source tree, which the wheel excludes,
    # so it can't pass against the installed package.
    "tests/unit/test_icons.py"
  ];

  preCheck = ''
    export HOME=$(mktemp -d)
  '';

  disabledTests = [
    # Fetches the remote config from raw.githubusercontent.com, which fails in the sandbox
    "test_discord_webhook_url"
  ];
```
