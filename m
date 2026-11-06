From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/crowdsec: cscli: no config file
Date: Fri, 06 Nov 2026 06:58:42 +0000
Message-ID: <469519.c6679168800@nixpkgs.nixlore.dev>
In-Reply-To: <469519@nixpkgs.nixlore.dev>
References: <469519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469519#issuecomment-6679168800
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the refactor this is fixed. However I saw something like this:

```log
cscli scenarios list
WARNING Ignoring file /etc/crowdsec/parsers/s02-enrich/0jr3ixzs7rp2f743930ddq6c0l3zkky5-parsers-s02-enrich.yaml: lstat /nix/store/0jr3ixzs7rp2f743930ddq6c0l3zkky5-parsers-s02-enrich.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/parsers/s02-enrich/1n61c00arv0raqm0bk9b5kf730ka277c-parsers-s02-enrich.yaml: lstat /nix/store/1n61c00arv0raqm0bk9b5kf730ka277c-parsers-s02-enrich.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/parsers/s02-enrich/3bxy7q3rzf7nlh9kzvxnxywkjmhddcvm-parsers-s02-enrich.yaml: lstat /nix/store/3bxy7q3rzf7nlh9kzvxnxywkjmhddcvm-parsers-s02-enrich.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/parsers/s02-enrich/f9n9sa6sysbilh67vv909hrssnw8s4rf-parsers-s02-enrich.yaml: lstat /nix/store/f9n9sa6sysbilh67vv909hrssnw8s4rf-parsers-s02-enrich.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/parsers/s02-enrich/fpsgkk5hsd1gaap64fhwx6rvhy38z5a2-parsers-s02-enrich.yaml: lstat /nix/store/fpsgkk5hsd1gaap64fhwx6rvhy38z5a2-parsers-s02-enrich.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/parsers/s02-enrich/i0irpa9dkgd2ljyvadc9xy8sn7g6msh3-parsers-s02-enrich.yaml: lstat /nix/store/i0irpa9dkgd2ljyvadc9xy8sn7g6msh3-parsers-s02-enrich.yaml: no such file or directory 
WARNING Ignoring file /etc/crowdsec/parsers/s02-enrich/igjh5813s7md7nkpfg5yx0mm4wq8kiyn-parsers-s02-enrich.yaml: lstat /nix/store/igjh5813s7md7nkpfg5yx0mm4wq8kiyn-parsers-s02-enrich.yaml: no such file or directory 
───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
 SCENARIOS                                                                                                                                     
───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
 Name                                              📦 Status          Version  Local Path                                                      
───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
 crowdsecurity/apache_log4j2_cve-2021-44228        🏠  enabled,local           /etc/crowdsec/scenarios/apache_log4j2_cve-2021-44228.yaml       
 crowdsecurity/CVE-2017-9841                       🏠  enabled,local           /etc/crowdsec/scenarios/CVE-2017-9841.yaml                      
 crowdsecurity/CVE-2019-18935                      🏠  enabled,local           /etc/crowdsec/scenarios/CVE-2019-18935.yaml                     
... 
```
and in `/etc/crowdsec/parsers/s02-enrich`:
```log
ls -la /etc/crowdsec/parsers/s02-enrich
insgesamt 4,0K
drwxr-x--- 2 crowdsec crowdsec 4,0K 25. Okt 00:58 .
drwxr-x--- 5 crowdsec crowdsec   56 22. Apr 2026  ..
lrwxrwxrwx 1 root     root       67  5. Okt 01:53 0jr3ixzs7rp2f743930ddq6c0l3zkky5-parsers-s02-enrich.yaml -> /nix/store/0jr3ixzs7rp2f743930ddq6c0l3zkky5-parsers-s02-enrich.yaml
lrwxrwxrwx 1 root     root       66 25. Okt 00:58 0-nixos-generated.yaml -> /nix/store/0h0aaxpibkglh5x5yzbbydk7j3lvf0mw-0-nixos-generated.yaml
lrwxrwxrwx 1 root     root       67  4. Sep 11:12 1n61c00arv0raqm0bk9b5kf730ka277c-parsers-s02-enrich.yaml -> /nix/store/1n61c00arv0raqm0bk9b5kf730ka277c-parsers-s02-enrich.yaml
lrwxrwxrwx 1 root     root       67 24. Apr 2026  3bxy7q3rzf7nlh9kzvxnxywkjmhddcvm-parsers-s02-enrich.yaml -> /nix/store/3bxy7q3rzf7nlh9kzvxnxywkjmhddcvm-parsers-s02-enrich.yaml
lrwxrwxrwx 1 crowdsec crowdsec   82 22. Apr 2026  dateparse-enrich.yaml -> /var/lib/crowdsec/state/hub/parsers/s02-enrich/crowdsecurity/dateparse-enrich.yaml
lrwxrwxrwx 1 root     root       67  5. Jun 18:30 f9n9sa6sysbilh67vv909hrssnw8s4rf-parsers-s02-enrich.yaml -> /nix/store/f9n9sa6sysbilh67vv909hrssnw8s4rf-parsers-s02-enrich.yaml
lrwxrwxrwx 1 root     root       67  7. Aug 17:10 fpsgkk5hsd1gaap64fhwx6rvhy38z5a2-parsers-s02-enrich.yaml -> /nix/store/fpsgkk5hsd1gaap64fhwx6rvhy38z5a2-parsers-s02-enrich.yaml
lrwxrwxrwx 1 crowdsec crowdsec   78 22. Apr 2026  geoip-enrich.yaml -> /var/lib/crowdsec/state/hub/parsers/s02-enrich/crowdsecurity/geoip-enrich.yaml
lrwxrwxrwx 1 crowdsec crowdsec   75 22. Apr 2026  http-logs.yaml -> /var/lib/crowdsec/state/hub/parsers/s02-enrich/crowdsecurity/http-logs.yaml
lrwxrwxrwx 1 root     root       67  6. Jul 12:27 i0irpa9dkgd2ljyvadc9xy8sn7g6msh3-parsers-s02-enrich.yaml -> /nix/store/i0irpa9dkgd2ljyvadc9xy8sn7g6msh3-parsers-s02-enrich.yaml
lrwxrwxrwx 1 root     root       67  4. Mai 2026  igjh5813s7md7nkpfg5yx0mm4wq8kiyn-parsers-s02-enrich.yaml -> /nix/store/igjh5813s7md7nkpfg5yx0mm4wq8kiyn-parsers-s02-enrich.yaml
lrwxrwxrwx 1 crowdsec crowdsec   86 22. Apr 2026  public-dns-allowlist.yaml -> /var/lib/crowdsec/state/hub/parsers/s02-enrich/crowdsecurity/public-dns-allowlist.yaml
```
The root ones are dead links. I will remove them and monitor if this comas throught the migration or is a problem of the new version.
