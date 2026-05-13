From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.production: 595.58.03 -> 595.71.05
Date: Wed, 13 May 2026 00:42:43 +0000
Message-ID: <514481.c4436022174@nixpkgs.nixlore.dev>
In-Reply-To: <514481@nixpkgs.nixlore.dev>
References: <514481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514481#issuecomment-4436022174
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone looking here for solutions, you can build a specific driver version while updating the rest of your system:

```NIX
hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
  version = "595.58.03";
  sha256_64bit = "sha256-jA1Plnt5MsSrVxQnKu6BAzkrCnAskq+lVRdtNiBYKfk=";
  openSha256 = lib.fakeHash;
  settingsSha256 = "sha256-2vLF5Evl2D6tRQJo0uUyY3tpWqjvJQ0/Rpxan3NOD3c=";

  # headless servers only feature, disabling at
  # the package level because that's one less
  # hash to define.
  usePersistenced = false;
};
```
