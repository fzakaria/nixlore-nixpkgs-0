From: "mhdask" <mhdask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] balatro-mod-manager: init at 0.4.0
Date: Mon, 09 Feb 2026 20:35:53 +0000
Message-ID: <488158.rc2784406963@nixpkgs.nixlore.dev>
In-Reply-To: <488158.rc2778389454@nixpkgs.nixlore.dev>
References: <488158@nixpkgs.nixlore.dev> <488158.rc2778389454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488158#discussion_r2784406963
X-GitHub-Login: mhdask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/balatro-mod-manager/package.nix b/pkgs/by-name/ba/balatro-mod-manager/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    outputHashMode = "recursive";
> +    outputHashAlgo = "sha256";
> +    outputHash = "sha256-97O4DrnjZO2mhSrCQz9xbcRCSaxMNNa4NaLNPlmecJg=";
> +  };
> +
> +  cargoHash = "sha256-TPZf4jtv/3mIpe6ASzPkIusQC/iPFpYN51XiiH6pkZc=";
> +
> +  doCheck = false;

Some tests are failling due to the nix sandbox

This is the minimum `checkFlags` needed for running the remaining tests succesfully:
```nix
  checkFlags = [
    # skip tests that depend on networking
    "--skip paging_stops_when_cursor_is_none"
    "--skip apply_changed_updates_and_deletes"
    # skip tests that looks for CA certificates
    "--skip test_is_installed_with_no_dir"
    "--skip test_mod_installer_new"
  ];
```

I am unsure what is the best way to do this, skip all tests, or only these?
