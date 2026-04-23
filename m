From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.fetchCargoVendor: set a custom User-Agent
Date: Thu, 23 Apr 2026 12:10:13 +0000
Message-ID: <512735.c4304233455@nixpkgs.nixlore.dev>
In-Reply-To: <512735@nixpkgs.nixlore.dev>
References: <512735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512735#issuecomment-4304233455
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao The tarball downloads themselves are FOD-cached, but `fetch-cargo-vendor.nix` has a second stage right after:

```nix
runCommand "${name}-vendor" {
  inherit vendorStaging;
  nativeBuildInputs = [ fetchCargoVendorUtil cargo replaceWorkspaceValues ];
} ''
  fetch-cargo-vendor-util create-vendor "$vendorStaging" "$out"
''
```

That `-vendor` derivation is the one that's actually consumed as `cargoDeps` by `buildRustPackage` and has no `outputHash`, so it's input-addressed. Its store path depends on the util's store path, which this PR changes. At least that's my understanding.
