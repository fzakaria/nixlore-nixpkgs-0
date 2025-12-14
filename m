From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: remove remaining `meta = with .*lib;`
Date: Sun, 14 Dec 2025 20:21:50 +0000
Message-ID: <470830.c3651996559@nixpkgs.nixlore.dev>
In-Reply-To: <470830@nixpkgs.nixlore.dev>
References: <470830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470830#issuecomment-3651996559
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed using [meta-checker](https://github.com/booxter/nixpkgs-meta-checker) that only `netdata` has its `meta` touched, as expected (separated the fix for `changelog` field into a separate commit):

```
$ ./diff_all_meta.sh pre post
== Diffing x86_64-linux ==
* netdata changed
    - changelog: "https://github.com/netdata/netdata/releases/tag/v26.05pre-git"
    + changelog: "https://github.com/netdata/netdata/releases/tag/v2.8.0"
* netdataCloud changed
    - changelog: "https://github.com/netdata/netdata/releases/tag/v26.05pre-git"
    + changelog: "https://github.com/netdata/netdata/releases/tag/v2.8.0"

== Diffing x86_64-darwin ==
* netdata changed
    - changelog: "https://github.com/netdata/netdata/releases/tag/v26.05pre-git"
    + changelog: "https://github.com/netdata/netdata/releases/tag/v2.8.0"
* netdataCloud changed
    - changelog: "https://github.com/netdata/netdata/releases/tag/v26.05pre-git"
    + changelog: "https://github.com/netdata/netdata/releases/tag/v2.8.0"

== Diffing aarch64-linux ==
* netdata changed
    - changelog: "https://github.com/netdata/netdata/releases/tag/v26.05pre-git"
    + changelog: "https://github.com/netdata/netdata/releases/tag/v2.8.0"
* netdataCloud changed
    - changelog: "https://github.com/netdata/netdata/releases/tag/v26.05pre-git"
    + changelog: "https://github.com/netdata/netdata/releases/tag/v2.8.0"

== Diffing aarch64-darwin ==
* netdata changed
    - changelog: "https://github.com/netdata/netdata/releases/tag/v26.05pre-git"
    + changelog: "https://github.com/netdata/netdata/releases/tag/v2.8.0"
* netdataCloud changed
    - changelog: "https://github.com/netdata/netdata/releases/tag/v26.05pre-git"
    + changelog: "https://github.com/netdata/netdata/releases/tag/v2.8.0"
```
