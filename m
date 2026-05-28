From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcmi: fix build (broken hash)
Date: Thu, 28 May 2026 22:26:47 +0000
Message-ID: <524297.c4568842845@nixpkgs.nixlore.dev>
In-Reply-To: <524297@nixpkgs.nixlore.dev>
References: <524297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524297#issuecomment-4568842845
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the hash changed again.

@azahi Let's compare the content of that source checkout dir between our machines.

I'm running this for commit 78e157309ea3f035ee738035be3b501d5c42b0c6

```
$ nix eval --raw .#vcmi.src.outPath
/nix/store/xcqlksv6bjml933pzfzbjxyfm9qiw98c-source

$ src=/nix/store/xcqlksv6bjml933pzfzbjxyfm9qiw98c-source
find "$src" -type f -print0 \
        | sort -z \
        | xargs -0 sha256sum \
        | sed "s|  $src/|  |" \
        > vcmi-source-file-hashes.txt

$ wc -l vcmi-source-file-hashes.txt 
4652 vcmi-source-file-hashes.txt

$  src="$(nix eval --raw .#vcmi.src.outPath)"
$  drv="$(nix eval --raw .#vcmi.src.drvPath)"

$  {
    echo "src=$src"
    echo "drv=$drv"
    echo "narHash=$(nix hash path "$src")"
    echo
    nix derivation show "$drv" \
      | jq '.derivations | to_entries[0].value | {
          outputs,
          structuredAttrs: {
            url: .structuredAttrs.url,
            rev: .structuredAttrs.rev,
            tag: .structuredAttrs.tag,
            fetchSubmodules: .structuredAttrs.fetchSubmodules,
            fetcher: .structuredAttrs.fetcher,
            leaveDotGit: .structuredAttrs.leaveDotGit,
            deepClone: .structuredAttrs.deepClone,
            fetchTags: .structuredAttrs.fetchTags
          }
        }'
  } > vcmi-source-metadata.txt

$ cat vcmi-source-metadata.txt 
src=/nix/store/xcqlksv6bjml933pzfzbjxyfm9qiw98c-source
drv=/nix/store/bkgh9ppiad8ij9iyx1ir4avv0zpql27w-source.drv
narHash=sha256-iV1twkoOJyUsUkq17mdTYk1YvfmUtLHdtR3H77BoNJk=

{
  "outputs": {
    "out": {
      "hash": "sha256-iV1twkoOJyUsUkq17mdTYk1YvfmUtLHdtR3H77BoNJk=",
      "method": "nar"
    }
  },
  "structuredAttrs": {
    "url": "https://github.com/vcmi/vcmi.git",
    "rev": "refs/tags/1.7.4",
    "tag": "1.7.4",
    "fetchSubmodules": true,
    "fetcher": "/nix/store/yrxaypx05y30gpl7gm8nwnw622ba39ac-nix-prefetch-git",
    "leaveDotGit": false,
    "deepClone": false,
    "fetchTags": false
  }
}
```

I built the file with hashes of each source file in that checkout: 
[vcmi-source-file-hashes.txt](https://github.com/user-attachments/files/28370011/vcmi-source-file-hashes.txt)

Could you use the same commit 78e157309ea3f035ee738035be3b501d5c42b0c6 and run the same commands and compare the results with mine or share them, please?
