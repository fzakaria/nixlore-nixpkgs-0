From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mathematica: Fetch from URL instead of `requireFile`
Date: Sat, 11 Oct 2025 01:57:02 +0000
Message-ID: <450869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450869
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From AUR package, this command is used to get the download link:

```shell
curl -s 'https://www.wolfram.com/download-center/' \
    | grep 'account.wolfram.com/dl/WolframApp' \
    | grep -E "version=${_pkgver}\b" \
    | grep 'platform=Linux' \
    | grep -v 'includesDocumentation=false' \
    | sed -E 's/.*href="([^"]+)".*/\1/' \
    | uniq
```

This link does not seem to change, so we should be able to just use `fetchurl`. The above command can be put in an update script.

Maintainers: @herberteuler @rafaelrc7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/450869
