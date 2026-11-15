From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] rustplatform.cargoSetupHook: force common system libs
Date: Sun, 15 Nov 2026 03:57:16 +0000
Message-ID: <537108.c6888852822@nixpkgs.nixlore.dev>
In-Reply-To: <537108@nixpkgs.nixlore.dev>
References: <537108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537108#issuecomment-6888852822
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No matter what happens, the crate will link to aws-lc and the others. The difference is that before this patch it will statically link to a pinned vendored version that is downloaded with the crate. This means that if zstd, aws-lc, or the others have a [security vulnerability](https://nvd.nist.gov/vuln/detail/cve-2026-116591), the crate will continue using the pinned version from several months or years ago. This changes it to link to our libraries that are updated.
