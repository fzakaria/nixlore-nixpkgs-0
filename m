From: "salva09" <salva09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Cosmic stable 1.0.14
Date: Wed, 27 May 2026 17:03:58 +0000
Message-ID: <524670.c4556767857@nixpkgs.nixlore.dev>
In-Reply-To: <524670@nixpkgs.nixlore.dev>
References: <524670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524670#issuecomment-4556767857
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to build the package using it's `Cargo.lock` instead of `cargoHash` like this
```nix
#cargoHash = "sha256-P6ovsBOlhp5lubwa42UpUlTFxzqzYHGth2zf4XGhtWM=";

cargoLock = {
  lockFile = ./Cargo.lock;
  outputHashes = {
    "atomicwrites-0.4.2" = lib.fakeHash;
    "clipboard_macos-0.1.0" = lib.fakeHash;
    "cosmic-config-0.1.0" = lib.fakeHash;
    "cosmic-settings-config-0.1.0" = "sha256-w3F7RU1i/ppE1F0LEAGKK5S7PecOMp3gMuFQF62HWp4=";
    "smithay-clipboard-0.8.0" = lib.fakeHash;
    "upower_dbus-0.3.2" = lib.fakeHash;
  };
};
```

And right now it's failing trying to build `known-folders-1.4.0`
```bash
error: Cannot build '/nix/store/4363zlbd9ki6101kvdd1f9n7s3b3m12c-crate-known-folders-1.4.0.tar.gz.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/q57b927v4r3fkxvkmi3vyrzdcm166v1f-crate-known-folders-1.4.0.tar.gz
       Last 17 log lines:
       > structuredAttrs is enabled
       >
       > trying https://crates.io/api/v1/crates/known-folders/1.4.0/download
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 403
       > Warning: Problem (retrying all errors). Retrying in 1 second. 3 retries left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 403
       > Warning: Problem (retrying all errors). Retrying in 2 seconds. 2 retries left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 403
       > Warning: Problem (retrying all errors). Retrying in 4 seconds. 1 retry left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 403
       > error: cannot download crate-known-folders-1.4.0.tar.gz from any mirror
       For full logs, run:
         nix log /nix/store/4363zlbd9ki6101kvdd1f9n7s3b3m12c-crate-known-folders-1.4.0.tar.gz.drv
error: Cannot build '/nix/store/h1kxzcia98fn2vwysycb7293yb111r3v-known-folders-1.4.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/a9dga7g7nkd8k1y3lblj1ld2rxqwwgsy-known-folders-1.4.0
```
