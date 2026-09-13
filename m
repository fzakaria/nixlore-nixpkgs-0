From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.licenses: expose mkLicense
Date: Sun, 13 Sep 2026 19:11:00 +0000
Message-ID: <562287.r5191847523@nixpkgs.nixlore.dev>
In-Reply-To: <562287@nixpkgs.nixlore.dev>
References: <562287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562287#pullrequestreview-5191847523
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Test 1
```sh
> nix eval --expr '(import ./. {}).lib.licenses.mkLicense {
  shortName = "my-lic";
  fullName = "My Custom License";
  url = "https://example.com";
  free = true;
}' --impure

{ deprecated = false; free = true; fullName = "My Custom License"; licenseType = "simple"; redistributable = true; shortName = "my-lic"; url = "https://example.com"; }
```
Test 2
```sh
> nix eval --expr '(import ./. {}).lib.licenses.abstyles' --impure

{ deprecated = false; free = true; fullName = "Abstyles License"; licenseType = "simple"; redistributable = true; shortName = "abstyles"; spdxId = "Abstyles"; url = "https://spdx.org/licenses/Abstyles.html"; }
```

Reviewed-by: eveeifyeve <eveeifyeve@users.noreply.github.com>
