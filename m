From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libxml2: 2.14.6 -> 2.15.0
Date: Mon, 22 Sep 2025 09:10:56 +0000
Message-ID: <444599.c3317725718@nixpkgs.nixlore.dev>
In-Reply-To: <444599@nixpkgs.nixlore.dev>
References: <444599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444599#issuecomment-3317725718
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things tested:
- `libxml2`
- `libxslt`
- `python3Packages.lxml`
- `xmlsec`
- `librsvg`
- `perlPackages.XMLLibXML` (includes some other perl xml deps)
- `xmlstarlet`
- `dvdauthor`
- `python3Packages.beautifulsoup4`
- `ldc`

This is basically all of the things that complained in the `libxml2` 2.13 -> 2.14 transition. I am reasonably confident this is not going to explode completely, even if merged now.

However, `librsvg` having a failing test because of the maximum element count is still concerning. I'll need to verify this is not a security-critical regression in `libxml2`. After that, this *should* be fine to merge.
