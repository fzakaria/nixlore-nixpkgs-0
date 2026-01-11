From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: remove superfluous disabled
Date: Sun, 11 Jan 2026 17:01:03 +0000
Message-ID: <479090.patch.1a04744f74b8@nixpkgs.nixlore.dev>
In-Reply-To: <479090@nixpkgs.nixlore.dev>
References: <479090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479090/commits/1a04744f74b8d9330e36dfb401aea6dba74fba79
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no need to disable Python packages for Python versions that are
no longer in Nixpkgs.
This change was generated using the following script:

    pattern='^\s*disabled\s*=\s*pythonOlder\s*"3\.\([0-9]\|10\)"\s*;\s*$'
    for f in $(find -name '*.nix'); do
        grep -q "$pattern" "$f" || continue
        sed -i "/$pattern/d" "$f"
        if [ $(grep -c pythonOlder "$f") == 1 ]; then
            sed -i '/^\s*pythonOlder,\s*$/d' "$f"
        fi
        nixfmt "$f"
    done
---
[nixlore: this commit changes 2972 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/1a04744f74b8d9330e36dfb401aea6dba74fba79.patch
