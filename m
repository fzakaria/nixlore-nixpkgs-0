From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.osprofiler: 4.3.0 -> 4.4.0
Date: Wed, 05 Aug 2026 15:25:46 +0000
Message-ID: <517019.rc3721840646@nixpkgs.nixlore.dev>
In-Reply-To: <517019.patch.3830532deb9d@nixpkgs.nixlore.dev>
References: <517019@nixpkgs.nixlore.dev> <517019.patch.3830532deb9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517019#discussion_r3721840646
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/osprofiler/default.nix b/pkgs/development/python-modules/osprofiler/default.nix

```suggestion
  nativeCheckInputs = [
    ddt
    docutils
    redis
    stestrCheckHook
  ];

  disabledTestsRegex = [
    "osprofiler\.tests\.unit\.drivers\.test_elasticsearch\..*"
    "osprofiler\.tests\.unit\.drivers\.test_mongodb\..*"
    "osprofiler\.tests\.unit\.drivers\.test_otlp\..*"
    "osprofiler\.tests\.unit\.drivers\.test_shell\..*"
  ];
```

Looks like Jaeger native client was replaced by OTLP and removed in last version.

We can now run the osprofiler tests.
