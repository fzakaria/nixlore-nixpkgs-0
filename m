From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 9.2.0389 -> 9.2.0541
Date: Fri, 10 Jul 2026 21:19:16 +0000
Message-ID: <525069.c4939622239@nixpkgs.nixlore.dev>
In-Reply-To: <525069@nixpkgs.nixlore.dev>
References: <525069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525069#issuecomment-4939622239
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This Vim package update, the latest we have, handled the following Vim security advisories:

| GHSA                | CVE            | Fixed by | Released on |
|---------------------|----------------|----------|-------------|
| GHSA-hwg5-3cxw-wvvg | CVE-2026-44656 | 9.2.0435 | 2026-05-03  |
| GHSA-q4jv-r9gj-6cwv | CVE-2026-45130 | 9.2.0450 | 2026-05-06  |
| GHSA-2fpv-9ff7-xg5w | CVE-2026-46483 | 9.2.0479 | 2026-05-14  |
| GHSA-66hr-7p6x-x5j3 | CVE-2026-43961 | 9.2.0480 | 2026-05-14  |
| GHSA-crm5-rh6j-2c7c | CVE-2026-47162 | 9.2.0495 | 2026-05-17  |
| GHSA-4473-94jm-w5x9 | CVE-2026-47167 | 9.2.0496 | 2026-05-17  |
| GHSA-3h95-3962-mmvf | —              | 9.2.0513 | 2026-05-22  |


Vim on NixOS 26.05 is on `9.2.0389`, so this PR likely can *just* be backported. Though it may be wise to backport the next update PR at the same time to prevent a needless staging cycle [some assembly required].

@philiptaron, since you are a maintainer of the `vim` package, are there any reasons always backporting to stable would be unwise? It looks like basically every vim upgrade is a security upgrade :upside_down_face:.

FWIW, an update today would fix the following security advisories:

| GHSA                | CVE            | Fixed by | Released on |
|---------------------|----------------|----------|-------------|
| GHSA-52mc-rq6p-rc7c | CVE-2026-52858 | 9.2.0561 | 2026-05-29  |
| GHSA-47gw-8gc3-mgcm | CVE-2026-52859 | 9.2.0565 | 2026-05-30  |
| GHSA-65p9-mwwx-7468 | CVE-2026-52860 | 9.2.0597 | 2026-06-04  |
| GHSA-wgh4-64f7-q3jq | CVE-2026-55693 | 9.2.0653 | 2026-06-15  |
| GHSA-qm9w-fmpj-879h | CVE-2026-55892 | 9.2.0662 | 2026-06-16  |
| GHSA-vhh8-v6wx-hjjh | CVE-2026-55895 | 9.2.0663 | 2026-06-16  |
| GHSA-f36c-2qcp-7gpw | CVE-2026-57451 | 9.2.0670 | 2026-06-17  |
| GHSA-c4j9-wr9j-4486 | CVE-2026-57452 | 9.2.0671 | 2026-06-18  |
| GHSA-x5fg-h5w9-9frf | CVE-2026-57453 | 9.2.0678 | 2026-06-20  |
| GHSA-ww8h-47xp-hp4w | CVE-2026-57454 | 9.2.0679 | 2026-06-20  |
| GHSA-q8mh-6qm3-25g4 | CVE-2026-57455 | 9.2.0698 | 2026-06-21  |
| GHSA-ppj8-wqjf-6fp3 | CVE-2026-57456 | 9.2.0699 | 2026-06-21  |
| GHSA-m3hf-xcm3-xhm2 | CVE-2026-59857 | 9.2.0725 | 2026-06-22  |
| GHSA-mf92-v4xw-j45x | CVE-2026-59858 | 9.2.0735 | 2026-06-26  |
| GHSA-fh26-8f79-wj97 | CVE-2026-59856 | 9.2.0736 | 2026-06-26  |
