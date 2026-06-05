From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustdesk
Date: Fri, 05 Jun 2026 12:12:29 +0000
Message-ID: <527155.c4631430372@nixpkgs.nixlore.dev>
In-Reply-To: <527155@nixpkgs.nixlore.dev>
References: <527155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527155#issuecomment-4631430372
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I was building a Flake and switching to 26.05.
25.11 built fine, just 26.05 and unstable did not build:

```
NIXPKGS_ALLOW_UNFREE=1 nix build 'github:NixOS/nixpkgs/6b316287bae2ee04c9b93c8c858d930fd07d7338#rustdesk' --impure                                                                                                                         
error: build of '/nix/store/6rcddyab81mdf9984b83jsp205yf8a1l-rustdesk-1.4.6-vendor-staging.drv' on 'ssh-ng://root@nixbuilder.fritz.box' failed: hash mismatch in fixed-output derivation '/nix/store/6rcddyab81mdf9984b83jsp205yf8a1l-rustdesk-1.4.6-vendor-staging.drv':
         specified: sha256-BYVqeuARE+B1AZLH0s5KlYz2/4qTB18LzzgiGBLXRYg=
            got:    sha256-iXlUXkgDFRg6ukFPSQiFgeD3ZW2Sxwj/aoNOJUOYC5w=
error: Cannot build '/nix/store/6rcddyab81mdf9984b83jsp205yf8a1l-rustdesk-1.4.6-vendor-staging.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/qpb9f1cfag7bxsxivdg2ah6i3sy0y763-rustdesk-1.4.6-vendor-staging
error: Cannot build '/nix/store/za7c89kvzzn1v3cbw2ynvir3an8mcc5i-rustdesk-1.4.6-vendor.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/22vzsibg637hzr7f12aaq5cxdn6znx05-rustdesk-1.4.6-vendor
error: Cannot build '/nix/store/g5dxxs4zr8njf6waz39zpbbc9sgcqsk2-rustdesk-1.4.6.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/y315fkb4m1vz61dk20jpz31xikdl2wkn-rustdesk-1.4.6
```

which is `nixpkgs: github:NixOS/nixpkgs/6b316287bae2ee04c9b93c8c858d930fd07d7338?narHash=sha256-bXMRa9VTsHSPXL4Cw8R6JJLQeY3Y/IP4%2BYJCYVmQ7FY%3D (2026-06-03 02:29:54)`

There's also a PR already to fix the build: https://github.com/NixOS/nixpkgs/pull/527831

I don't know why you are able to build it. Cache?
