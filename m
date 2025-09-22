From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: add support for `npm-shrinkwrap.json`
Date: Mon, 22 Sep 2025 11:43:03 +0000
Message-ID: <443832.c3318469186@nixpkgs.nixlore.dev>
In-Reply-To: <443832@nixpkgs.nixlore.dev>
References: <443832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443832#issuecomment-3318469186
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case someone needs convincing, you can confirm using the following script that npm does not read the `package-lock.json` when a `npm-shrinkwrap.json` is available:

```sh
rm -rf repro
(
    set -e
    mkdir repro
    cd repro
    echo '{}' > package.json
    echo 'invalid json' > package-lock.json
    ! npm ci
    echo '{}' > npm-shrinkwrap.json
    npm ci

    echo
    echo "=========="
    echo
    for file in *; do
        echo "=== Contents of $file ==="
        cat "$file"
        echo
    done
)
rm -rf repro
```

There is also this test case in npm repo: https://github.com/npm/cli/blob/d3896147c61b06d6d39a55bbb609f878548e0107/workspaces/arborist/test/shrinkwrap.js#L1612-L1620
