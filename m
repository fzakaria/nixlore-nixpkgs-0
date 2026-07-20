From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] storebackup: rename from storeBackup, enable structuredAttrs & strictDeps
Date: Mon, 20 Jul 2026 17:36:00 +0000
Message-ID: <489653.c5025230077@nixpkgs.nixlore.dev>
In-Reply-To: <489653@nixpkgs.nixlore.dev>
References: <489653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489653#issuecomment-5025230077
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

resulting diff:
```
$ diff --ignore-all-space -r result-before/ result-final/
```
```diff
diff '--color=auto' --ignore-all-space -r result-before/bin/.llt-wrapped result-final/bin/.llt-wrapped
1c1
< #!/nix/store/k7kxg101ikkm0cyf8jcqhg948vy542af-perl-5.42.0/bin/perl
---
> #!/nix/store/4fir7nibvp009gjqybiabvjq478vskgi-perl-5.42.0-env/bin/perl
diff '--color=auto' --ignore-all-space -r result-before/bin/linkToDirs.pl result-final/bin/linkToDirs.pl
14c14
< exec -a "$0" "/nix/store/2029g0vbrm2w754radrbqj557grwfdjv-store-backup-3.5.2/bin/.linkToDirs.pl-wrapped"  "$@"
---
> exec -a "$0" "/nix/store/xw6n9q4j65xvq77xb47zgqvkrpwvz7dm-storebackup-3.5.2/bin/.linkToDirs.pl-wrapped"  "$@"
diff '--color=auto' --ignore-all-space -r result-before/bin/llt result-final/bin/llt
14c14
< exec -a "$0" "/nix/store/2029g0vbrm2w754radrbqj557grwfdjv-store-backup-3.5.2/bin/.llt-wrapped"  "$@"
---
> exec -a "$0" "/nix/store/xw6n9q4j65xvq77xb47zgqvkrpwvz7dm-storebackup-3.5.2/bin/.llt-wrapped"  "$@"
diff '--color=auto' --ignore-all-space -r result-before/bin/multiTail.pl result-final/bin/multiTail.pl
14c14
< exec -a "$0" "/nix/store/2029g0vbrm2w754radrbqj557grwfdjv-store-backup-3.5.2/bin/.multiTail.pl-wrapped"  "$@"
---
> exec -a "$0" "/nix/store/xw6n9q4j65xvq77xb47zgqvkrpwvz7dm-storebackup-3.5.2/bin/.multiTail.pl-wrapped"  "$@"
diff '--color=auto' --ignore-all-space -r result-before/bin/storeBackup.pl result-final/bin/storeBackup.pl
14c14
< exec -a "$0" "/nix/store/2029g0vbrm2w754radrbqj557grwfdjv-store-backup-3.5.2/bin/.storeBackup.pl-wrapped"  "$@"
---
> exec -a "$0" "/nix/store/xw6n9q4j65xvq77xb47zgqvkrpwvz7dm-storebackup-3.5.2/bin/.storeBackup.pl-wrapped"  "$@"
diff '--color=auto' --ignore-all-space -r result-before/bin/storeBackupCheckBackup.pl result-final/bin/storeBackupCheckBackup.pl
14c14
< exec -a "$0" "/nix/store/2029g0vbrm2w754radrbqj557grwfdjv-store-backup-3.5.2/bin/.storeBackupCheckBackup.pl-wrapped"  "$@"
---
> exec -a "$0" "/nix/store/xw6n9q4j65xvq77xb47zgqvkrpwvz7dm-storebackup-3.5.2/bin/.storeBackupCheckBackup.pl-wrapped"  "$@"
diff '--color=auto' --ignore-all-space -r result-before/bin/storeBackupCheckSource.pl result-final/bin/storeBackupCheckSource.pl
14c14
< exec -a "$0" "/nix/store/2029g0vbrm2w754radrbqj557grwfdjv-store-backup-3.5.2/bin/.storeBackupCheckSource.pl-wrapped"  "$@"
---
> exec -a "$0" "/nix/store/xw6n9q4j65xvq77xb47zgqvkrpwvz7dm-storebackup-3.5.2/bin/.storeBackupCheckSource.pl-wrapped"  "$@"
diff '--color=auto' --ignore-all-space -r result-before/bin/storeBackupConvertBackup.pl result-final/bin/storeBackupConvertBackup.pl
14c14
< exec -a "$0" "/nix/store/2029g0vbrm2w754radrbqj557grwfdjv-store-backup-3.5.2/bin/.storeBackupConvertBackup.pl-wrapped"  "$@"
---
> exec -a "$0" "/nix/store/xw6n9q4j65xvq77xb47zgqvkrpwvz7dm-storebackup-3.5.2/bin/.storeBackupConvertBackup.pl-wrapped"  "$@"
diff '--color=auto' --ignore-all-space -r result-before/bin/storeBackupDel.pl result-final/bin/storeBackupDel.pl
14c14
< exec -a "$0" "/nix/store/2029g0vbrm2w754radrbqj557grwfdjv-store-backup-3.5.2/bin/.storeBackupDel.pl-wrapped"  "$@"
---
> exec -a "$0" "/nix/store/xw6n9q4j65xvq77xb47zgqvkrpwvz7dm-storebackup-3.5.2/bin/.storeBackupDel.pl-wrapped"  "$@"
diff '--color=auto' --ignore-all-space -r result-before/bin/storeBackupMergeIsolatedBackup.pl result-final/bin/storeBackupMergeIsolatedBackup.pl
14c14
< exec -a "$0" "/nix/store/2029g0vbrm2w754radrbqj557grwfdjv-store-backup-3.5.2/bin/.storeBackupMergeIsolatedBackup.pl-wrapped"  "$@"
---
> exec -a "$0" "/nix/store/xw6n9q4j65xvq77xb47zgqvkrpwvz7dm-storebackup-3.5.2/bin/.storeBackupMergeIsolatedBackup.pl-wrapped"  "$@"
diff '--color=auto' --ignore-all-space -r result-before/bin/storeBackupMount.pl result-final/bin/storeBackupMount.pl
14c14
< exec -a "$0" "/nix/store/2029g0vbrm2w754radrbqj557grwfdjv-store-backup-3.5.2/bin/.storeBackupMount.pl-wrapped"  "$@"
---
> exec -a "$0" "/nix/store/xw6n9q4j65xvq77xb47zgqvkrpwvz7dm-storebackup-3.5.2/bin/.storeBackupMount.pl-wrapped"  "$@"
diff '--color=auto' --ignore-all-space -r result-before/bin/storeBackupRecover.pl result-final/bin/storeBackupRecover.pl
14c14
< exec -a "$0" "/nix/store/2029g0vbrm2w754radrbqj557grwfdjv-store-backup-3.5.2/bin/.storeBackupRecover.pl-wrapped"  "$@"
---
> exec -a "$0" "/nix/store/xw6n9q4j65xvq77xb47zgqvkrpwvz7dm-storebackup-3.5.2/bin/.storeBackupRecover.pl-wrapped"  "$@"
diff '--color=auto' --ignore-all-space -r result-before/bin/storeBackupReplicationWizard.pl result-final/bin/storeBackupReplicationWizard.pl
14c14
< exec -a "$0" "/nix/store/2029g0vbrm2w754radrbqj557grwfdjv-store-backup-3.5.2/bin/.storeBackupReplicationWizard.pl-wrapped"  "$@"
---
> exec -a "$0" "/nix/store/xw6n9q4j65xvq77xb47zgqvkrpwvz7dm-storebackup-3.5.2/bin/.storeBackupReplicationWizard.pl-wrapped"  "$@"
diff '--color=auto' --ignore-all-space -r result-before/bin/storeBackupSearch.pl result-final/bin/storeBackupSearch.pl
14c14
< exec -a "$0" "/nix/store/2029g0vbrm2w754radrbqj557grwfdjv-store-backup-3.5.2/bin/.storeBackupSearch.pl-wrapped"  "$@"
---
> exec -a "$0" "/nix/store/xw6n9q4j65xvq77xb47zgqvkrpwvz7dm-storebackup-3.5.2/bin/.storeBackupSearch.pl-wrapped"  "$@"
diff '--color=auto' --ignore-all-space -r result-before/bin/storeBackupSetupIsolatedMode.pl result-final/bin/storeBackupSetupIsolatedMode.pl
14c14
< exec -a "$0" "/nix/store/2029g0vbrm2w754radrbqj557grwfdjv-store-backup-3.5.2/bin/.storeBackupSetupIsolatedMode.pl-wrapped"  "$@"
---
> exec -a "$0" "/nix/store/xw6n9q4j65xvq77xb47zgqvkrpwvz7dm-storebackup-3.5.2/bin/.storeBackupSetupIsolatedMode.pl-wrapped"  "$@"
diff '--color=auto' --ignore-all-space -r result-before/bin/storeBackupUpdateBackup.pl result-final/bin/storeBackupUpdateBackup.pl
14c14
< exec -a "$0" "/nix/store/2029g0vbrm2w754radrbqj557grwfdjv-store-backup-3.5.2/bin/.storeBackupUpdateBackup.pl-wrapped"  "$@"
---
> exec -a "$0" "/nix/store/xw6n9q4j65xvq77xb47zgqvkrpwvz7dm-storebackup-3.5.2/bin/.storeBackupUpdateBackup.pl-wrapped"  "$@"
diff '--color=auto' --ignore-all-space -r result-before/bin/storeBackupVersions.pl result-final/bin/storeBackupVersions.pl
14c14
< exec -a "$0" "/nix/store/2029g0vbrm2w754radrbqj557grwfdjv-store-backup-3.5.2/bin/.storeBackupVersions.pl-wrapped"  "$@"
---
> exec -a "$0" "/nix/store/xw6n9q4j65xvq77xb47zgqvkrpwvz7dm-storebackup-3.5.2/bin/.storeBackupVersions.pl-wrapped"  "$@"
diff '--color=auto' --ignore-all-space -r result-before/bin/storeBackup_du.pl result-final/bin/storeBackup_du.pl
14c14
< exec -a "$0" "/nix/store/2029g0vbrm2w754radrbqj557grwfdjv-store-backup-3.5.2/bin/.storeBackup_du.pl-wrapped"  "$@"
---
> exec -a "$0" "/nix/store/xw6n9q4j65xvq77xb47zgqvkrpwvz7dm-storebackup-3.5.2/bin/.storeBackup_du.pl-wrapped"  "$@"
diff '--color=auto' --ignore-all-space -r result-before/bin/storeBackupls.pl result-final/bin/storeBackupls.pl
14c14
< exec -a "$0" "/nix/store/2029g0vbrm2w754radrbqj557grwfdjv-store-backup-3.5.2/bin/.storeBackupls.pl-wrapped"  "$@"
---
> exec -a "$0" "/nix/store/xw6n9q4j65xvq77xb47zgqvkrpwvz7dm-storebackup-3.5.2/bin/.storeBackupls.pl-wrapped"  "$@"
diff '--color=auto' --ignore-all-space -r result-before/lib/stbuMd5Exec.pl result-final/lib/stbuMd5Exec.pl
1c1
< #!/nix/store/k7kxg101ikkm0cyf8jcqhg948vy542af-perl-5.42.0/bin/perl
---
> #!/nix/store/4fir7nibvp009gjqybiabvjq478vskgi-perl-5.42.0-env/bin/perl
diff '--color=auto' --ignore-all-space -r result-before/lib/stbuMd5cp.pl result-final/lib/stbuMd5cp.pl
1c1
< #!/nix/store/k7kxg101ikkm0cyf8jcqhg948vy542af-perl-5.42.0/bin/perl
---
> #!/nix/store/4fir7nibvp009gjqybiabvjq478vskgi-perl-5.42.0-env/bin/perl
```
