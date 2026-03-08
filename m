From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Bulk replace `http://` with `https://`
Date: Sun, 08 Mar 2026 14:34:30 +0000
Message-ID: <496560.c4019155744@nixpkgs.nixlore.dev>
In-Reply-To: <496560@nixpkgs.nixlore.dev>
References: <496560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496560#issuecomment-4019155744
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Summary of verification done so far:
- `nix build .#package.src --rebuild` (original method)
- Yank hashes and verify a hash mismatch is found
- `curl $(nix eval .#package.src.url)` (using curl options from fetchurl)
- `nix build --option store ./rebuild-store --option substitute false` of closure of all changed packages

Hash yanking and curl each found false positives. The mass closure rebuild succeeded with no issues aside from the patches in the linked PR. The curl one is probably the most trustworthy verification method.
