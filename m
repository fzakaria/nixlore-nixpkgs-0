From: "artur-sannikov" <artur-sannikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metaphlan: init at 4.2.4
Date: Fri, 15 May 2026 10:16:49 +0000
Message-ID: <504118.c4458925054@nixpkgs.nixlore.dev>
In-Reply-To: <504118@nixpkgs.nixlore.dev>
References: <504118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504118#issuecomment-4458925054
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To use this package, users should manually specify  the database location, because otherwise it will try to automatically download the DB to `/nix/store`, which is read-only.

I tested that it runs with the toy database `mpa_vJan21_TOY_CHOCOPhlAnSGB_202103`

```
mkdir db
metaphlan --nproc 4 --db_dir ./db --index mpa_vJan21_TOY_CHOCOPhlAnSGB_202103 SRS014476-Supragingival_plaque.fasta.gz --input_type fasta > SRS014476-Supragingival_plaque_profile.txt
```

It seems to run just fine. In this PR, it fails because of the outdated version of mafft or phylophlan, but I built it fine in this branch: https://github.com/artur-sannikov/nixpkgs/tree/build-metaphlan.

@Pandapip1 @SuperSandro2000 what are your thoughts?
