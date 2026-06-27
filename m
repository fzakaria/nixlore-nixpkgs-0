From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.torch: fix inductor on darwin
Date: Sat, 27 Jun 2026 19:47:18 +0000
Message-ID: <535046.rc3486667625@nixpkgs.nixlore.dev>
In-Reply-To: <535046.patch.a74832c7732d@nixpkgs.nixlore.dev>
References: <535046@nixpkgs.nixlore.dev> <535046.patch.a74832c7732d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535046#discussion_r3486667625
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchaudio/default.nix b/pkgs/development/python-modules/torchaudio/default.nix

```suggestion
  ]
  ++ lib.optionals stdenv.hostPlatform.isDarwin [
    # Passes, but hangs the build after Pytest completes
    "test/torchaudio_unittest/models/models_test.py::TestConvTasNet"
  ];
```
