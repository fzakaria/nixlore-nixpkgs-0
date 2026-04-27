From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-25.11] librechat: mark vulnerable
Date: Mon, 27 Apr 2026 14:48:51 +0000
Message-ID: <513974.c4327942673@nixpkgs.nixlore.dev>
In-Reply-To: <513974@nixpkgs.nixlore.dev>
References: <513974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513974#issuecomment-4327942673
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At a quick glance I couldn't find out which commits address these CVEs, so hard to tell. Either way it's probably better to mark it vulnerable for now, as the CVEs have been around for a few weeks now, and both backporting the updates (which depend on the new fetcher version) as well as finding and applying only the fixes would take some more time.

Edit: at a second look, it seems only https://github.com/danny-avila/LibreChat/security/advisories/GHSA-5m32-chq6-232p affects 0.8.0. The other two CVEs only mention 0.8.3: https://github.com/danny-avila/LibreChat/security/advisories/GHSA-qrm5-r67f-6692 https://github.com/danny-avila/LibreChat/security/advisories/GHSA-w5r7-4f94-vp4c

Edit 2: The DoS fix appears to be in https://github.com/danny-avila/LibreChat/commit/b8c31e73146673173ff3a337cb67a22af1d76fe9

Edit 3: https://github.com/danny-avila/LibreChat/security/advisories/GHSA-qrm5-r67f-6692 does affect 0.8.0 after all (which I conclude after having checked the code paths myself), the fix for which can be found in https://github.com/danny-avila/LibreChat/commit/f67bbb2bc5e1722c91a106f166629a026c6f0d6a

Edit 4: I have removed CVE-2026-31943 from the listed vulnerabilities as it does indeed not affect 0.8.0
