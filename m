From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgresql_17 (without sandbox)
Date: Sun, 05 Oct 2025 09:06:51 +0000
Message-ID: <448752.c3368882589@nixpkgs.nixlore.dev>
In-Reply-To: <448752@nixpkgs.nixlore.dev>
References: <448752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448752#issuecomment-3368882589
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error I am getting on staging is different:
```
make[2]: Leaving directory '/build/source/src/backend/parser'
make[1]: Leaving directory '/build/source/src/backend'
make -C doc all
make[1]: Entering directory '/build/source/doc'
make -C src all
make[2]: Entering directory '/build/source/doc/src'
make -C sgml all
make[3]: Entering directory '/build/source/doc/src/sgml'
{ \
  echo "<!ENTITY version \"17.6\">"; \
  echo "<!ENTITY majorversion \"17\">"; \
} > version.sgml
'/nix/store/k2y9xpcdqxma66kag80nhbv0pq2bznzf-perl-5.40.0/bin/perl' ./mk_feature_tables.pl YES ../../../src/backend/catalog/sql_feature_packages.txt ../../../src/backend/catalog/sql_features.txt > features-supported.sgml
'/nix/store/k2y9xpcdqxma66kag80nhbv0pq2bznzf-perl-5.40.0/bin/perl' ./mk_feature_tables.pl NO ../../../src/backend/catalog/sql_feature_packages.txt ../../../src/backend/catalog/sql_features.txt > features-unsupported.sgml
'/nix/store/k2y9xpcdqxma66kag80nhbv0pq2bznzf-perl-5.40.0/bin/perl' ./generate-errcodes-table.pl ../../../src/backend/utils/errcodes.txt > errcodes-table.sgml
'/nix/store/k2y9xpcdqxma66kag80nhbv0pq2bznzf-perl-5.40.0/bin/perl' ./generate-keywords-table.pl . > keywords-table.sgml
'/nix/store/k2y9xpcdqxma66kag80nhbv0pq2bznzf-perl-5.40.0/bin/perl' ./generate-targets-meson.pl targets-meson.txt generate-targets-meson.pl > targets-meson.sgml
'/nix/store/k2y9xpcdqxma66kag80nhbv0pq2bznzf-perl-5.40.0/bin/perl' ../../../src/backend/utils/activity/generate-wait_event_types.pl --docs ../../../src/backend/utils/activity/wait_event_names.txt
/nix/store/casz7al9kpkg52sn156h6slqijwkybqj-libxml2-2.15.0-bin/bin/xmllint --nonet --path . --path . --output postgres-full.xml --noent --valid postgres.sgml
ref/pg_combinebackup.sgml:287: validity error : standalone: normalization of attribute linkend on xref by external subset declaration
   state of the cluster using <xref linkend="app-pgchecksums "/> is
```
(only visible for me with `--cores 1`)
