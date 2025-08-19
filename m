From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grype: 0.92.2 -> 0.98.0
Date: Tue, 19 Aug 2025 17:11:30 +0000
Message-ID: <434824.rc2285858655@nixpkgs.nixlore.dev>
In-Reply-To: <434824.patch.54bcda1c432e@nixpkgs.nixlore.dev>
References: <434824@nixpkgs.nixlore.dev> <434824.patch.54bcda1c432e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434824#discussion_r2285858655
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grype/package.nix b/pkgs/by-name/gr/grype/package.nix
> @@ -75,7 +75,7 @@ buildGoModule (finalAttrs: {
>      substituteInPlace test/cli/db_providers_test.go \
>        --replace-fail "TestDBProviders" "SkipDBProviders"
>      substituteInPlace grype/presenter/cyclonedx/presenter_test.go \
> -      --replace-fail "TestCycloneDxPresenterDir" "SkipCycloneDxPresenterDir"

```
ok  	github.com/anchore/grype/grype/matcher/stock	0.021s
ok  	github.com/anchore/grype/grype/pkg	0.045s
ok  	github.com/anchore/grype/grype/pkg/qualifier/platformcpe	0.020s
ok  	github.com/anchore/grype/grype/pkg/qualifier/rpmmodularity	0.019s
--- FAIL: TestCycloneDxPresenterDir (0.00s)
    presenter_test.go:166: diff:   (
          	"""
          	... // 19 identical lines
          	      "bom-ref": "163686ac6e30c752",
          	      "type": "file",
        - 	      "name": ""
        + 	      "name": "/build/TestCycloneDxPresenterDir3798792616/001"
          	    }
          	  },
          	... // 142 identical lines
          	"""
          )
FAIL
FAIL	github.com/anchore/grype/grype/presenter/cyclonedx	0.030s
FAIL
```

this test still needs to be skipped
