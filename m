From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] various: fix pname misuse in urls
Date: Mon, 26 Jan 2026 11:50:39 +0000
Message-ID: <483962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483962
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ref: https://github.com/NixOS/nixpkgs/issues/277994

pname misuse in urls was easy to automatically fix

script:
```fish
for i in (rg 'url = .*\$\{pname\}' */*/package.nix | cat)
    set file (string split -m 1 : $i -f 1)
    set line (string split -m 1 : $i -f 2)
    set pname (rg -F 'pname =' $file | cut -d '"' -f 2)
    if test (count $pname) -eq 1
        sd -F $line (echo $line | sd -F '${pname}' "$pname") $file
    end
    if rg --quiet 'pname[^ ][^=]' $file
        git restore $file
    end
end

set torestore; for i in (git show HEAD | rg -F '+++ b/' | cut -d / -f 2-)
    set pname (string split / $i -f 4)
    if ! nix eval .#$pname
        set torestore $torestore $i
    end
end

git restore $torestore

nix fmt
```

## Things done

- [x] checked that urls don't change (see @gepbird&ZeroWidthSpace;s review below)
- [x] changes do not require release notes
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/483962
base-commit: d8719a07c58f352a535d61b18bacb158d17d963f
