From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fire: disable testFireAsyncio for Python 3.14
Date: Wed, 14 Jan 2026 18:59:59 +0000
Message-ID: <480040.rc2691671511@nixpkgs.nixlore.dev>
In-Reply-To: <480040.patch.845a4a129e2b@nixpkgs.nixlore.dev>
References: <480040@nixpkgs.nixlore.dev> <480040.patch.845a4a129e2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480040#discussion_r2691671511
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fire/default.nix b/pkgs/development/python-modules/fire/default.nix

Just to make this easy:

```sh
disabledTests = lib.optionals (pythonAtLeast "3.14") [
  #RuntimeError: There is no current event loop in thread 'MainThread'
  "testFireAsyncio"
];
```

and remember to add `pythonAtLeast` to the inputs up top.
