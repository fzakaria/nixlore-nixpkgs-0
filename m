From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cups: 2.4.20 -> 2.4.21
Date: Wed, 09 Dec 2026 16:07:38 +0000
Message-ID: <599600.c7557487006@nixpkgs.nixlore.dev>
In-Reply-To: <599600@nixpkgs.nixlore.dev>
References: <599600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599600#issuecomment-7557487006
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would handle the following upstream advisories:

| Advisory            |                 | Title                                                                                                                                                                     |
|---------------------|-----------------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| GHSA-5v9q-84cf-2ww4 |                 | CUPS Local Authentication Certificate Disclosure via Attacker-Controlled AF_UNIX Printer URI                                                                              |
| GHSA-8g82-45xh-j7qh |                 | CUPS: auth-info-required=none causes an infinite loop in save_auth_info()                                                                                                 |
| GHSA-x75c-fjjg-wmmp |                 | NULL dereference in ippValidateAttributes from a 22-byte malformed IPP response (no-value tag upgraded to TEXT on a continuation value)                                   |
| GHSA-w5p3-jrq8-wx4v |                 | Unauthenticated RCE via octetString Newline Injection into FoomaticRIPCommandLine PPD Keyword                                                                             |
| GHSA-hp44-ph36-rc52 |                 | Persistent Default Printer Override via Newline Injection in CUPS Destination Names                                                                                       |
| GHSA-p6cf-j6h3-rcf7 |                 | CUPS cupsd vulnerable to denial of service through improper IPP attribute validation                                                                                      |
| GHSA-g863-fq3c-86jm |                 | Stack Buffer Overflow in CUPS SNMP Supply Processing Allows Persistent Print Backend DoS                                                                                  |
| GHSA-fw5x-gqfr-7jh7 |                 | CUPS cupsd: use-after-free when dereferencing job->filetypes from a printer-private document-format                                                                       |
| GHSA-f33q-qc2j-585m |                 | cupsd local certificates come from random(), which cupsd re-seeds with time(NULL) when a job's saved authentication data is removed (2.4.x and master without arc4random) |
| GHSA-8q78-mrwh-rm85 |                 | CUPS cupsd local authentication leaks the root certificate token, granting cupsd administrator privileges                                                                 |
| GHSA-5cpc-rwrw-jp83 |                 | CUPS: SNMP marker-levels formatting overflows a stack buffer in backendSNMPSupplies() of the network backends (ANT-2026-JRXF4QFG)                                         |
| GHSA-56v5-mj3w-4f59 |                 | CUPS: Print-Job with many INT_MIN resolution values overflows the get_options() heap buffer in cupsd (ANT-2026-AS9CM0E9)                                                  |
| GHSA-3mc2-9qgx-j5rx |                 | CUPS cupsd: use-after-free in Set-Job-Attributes handling of job-printer-state-message                                                                                    |
| GHSA-58wv-9ffm-5w78 | CVE-2026-107655 | Embedded job ticket comments can lead to a crash                                                                                                                          |
| GHSA-hhw5-qqmc-p6rg | CVE-2026-107885 | Incomplete Send-Document request globally suppresses job submission timeouts, allowing unauthenticated DoS                                                                |
