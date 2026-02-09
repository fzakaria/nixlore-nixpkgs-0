From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lib.maintainers: Require uniqueness of github[Id], email and matrix fields
Date: Mon, 09 Feb 2026 20:59:28 +0000
Message-ID: <488851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488851
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found some non-unique values while working on https://github.com/NixOS/nixpkgs/pull/488014. Let's prevent this from happening again. 

Ping @arcuru, @asciimoth, @elpdt852, @mupdt, @lbpdt 

## Things done
- [x] Ran `nix-build lib/tests/release.nix` after the first commit, which shows the non-unique values:
  ```nix
    error: lib.maintainers has non-unique fields: {
    email = {
      "nix@pdtpartners.com" = [
        "elpdt852"
        "lbpdt"
        "mupdt"
      ];
      "patrick@jackson.dev" = [
        "arcuru"
        "patricksjackson"
      ];
    };
    github = {
      arcuru = [
        "arcuru"
        "patricksjackson"
      ];
      asciimoth = [
        "DomesticMoth"
        "asciimoth"
      ];
    };
    githubId = {
      "160646" = [
        "arcuru"
        "patricksjackson"
      ];
      "91414737" = [
        "DomesticMoth"
        "asciimoth"
      ];
    };
  }
  ```
- [x] Ran `nix-build lib/tests/release.nix` successfully after the second commit

---
GitHub: https://github.com/NixOS/nixpkgs/pull/488851
base-commit: f511b1eb7dcf5f1045e4042ccc2e5480809e1ed6
