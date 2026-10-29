From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.fpdf2 2.8.9
Date: Thu, 29 Oct 2026 04:47:36 +0000
Message-ID: <580380.c6488213344@nixpkgs.nixlore.dev>
In-Reply-To: <580380@nixpkgs.nixlore.dev>
References: <580380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580380#issuecomment-6488213344
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fpdf2 2.8.9` shipped its `image_with_explicit_dimensions.pdf` reference against pillow 12, but release-26.05 now has pillow 13.0.0 via #575689 (backported in #576110). That is why the hash test fails here while unstable (pillow 12.3.0) stays green.

Upstream already regenerated the reference for pillow 13 on master in py-pdf/fpdf2#2043 (commit `2ee9b3c`)
