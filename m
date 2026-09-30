From: "ndenissov" <ndenissov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] linuxPackages.nvidiaPackages.legacy_580: 580.173.02 -> 580.178.04
Date: Wed, 30 Sep 2026 13:27:42 +0000
Message-ID: <563993.c5912268807@nixpkgs.nixlore.dev>
In-Reply-To: <563993@nixpkgs.nixlore.dev>
References: <563993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563993#issuecomment-5912268807
X-GitHub-Login: ndenissov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand the concern regarding driver changes in stable branches, but there are a few important points to consider:

1. **Precedent in this exact branch**: An identical backport for this package was already approved and merged into `release-26.05` in #538400 (`580.142 -> 580.173.02`) to resolve kernel compatibility issues.
2. **Maintenance burden of `mkDriver`**: Hardcoding driver versions and hashes via `mkDriver` in local system configurations forces users out of the regular update path, preventing them from receiving future point releases and security fixes automatically when regular kernel updates arrive via the channel.
3. **Low regression scope**: `580.178.04` is a minor point release within the 580 LTS branch, primarily addressing the API removals introduced in Linux 7.2 without introducing major changes.

Given that kernel updates continue to arrive in `release-26.05`, keeping the LTS driver compatible with available kernels in the channel is preferable to requiring manual workarounds.
