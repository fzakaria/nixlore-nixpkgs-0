From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bulk_extractor: fix build, move off of Python310
Date: Sat, 14 Feb 2026 18:05:40 +0000
Message-ID: <489434.rc2807759585@nixpkgs.nixlore.dev>
In-Reply-To: <489434.patch.2df2932c29ed@nixpkgs.nixlore.dev>
References: <489434@nixpkgs.nixlore.dev> <489434.patch.2df2932c29ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489434#discussion_r2807759585
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bulk_extractor/package.nix b/pkgs/by-name/bu/bulk_extractor/package.nix

```suggestion
  };

  # Fix gcc15 build failures due to missing <cstdint>
  # Tracking: https://github.com/NixOS/nixpkgs/issues/475479
  postPatch = ''
    sed -i '1i #include <cstdint>' src/exif_entry.h
  '';
```
