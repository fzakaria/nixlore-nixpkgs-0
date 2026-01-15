From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] misskey: 2025.7.0 -> 2025.12.2; use nix-update-script
Date: Thu, 15 Jan 2026 06:05:58 +0000
Message-ID: <477674.c3753037670@nixpkgs.nixlore.dev>
In-Reply-To: <477674@nixpkgs.nixlore.dev>
References: <477674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477674#issuecomment-3753037670
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like there's some sort of CVE going on here: https://repology.org/project/misskey/cves
> 
> https://repology.org/project/misskey/versions

The details for [CVE-2025-66402](https://nvd.nist.gov/vuln/detail/CVE-2025-66402) state that:

> Starting in version 13.0.0-beta.16 and prior to version 2025.12.0, an actor who does not have permission to view favorites or clips can can export the posts and view the contents. Version 2025.12.0 fixes the issue.

And for [CVE-2025-66482](https://nvd.nist.gov/vuln/detail/CVE-2025-66482):

> However, it is initialized with an insecure default value before version 2025.12.0-alpha.2, making it still vulnerable if the configuration is not set correctly. This is patched in v2025.12.0-alpha.2

And indeed, at the bottom, both state that they're `Up to (excluding) 2025.12.0`, so I think we're good. I guess it will stay marked vulnerable on repology until the version is updated there.
