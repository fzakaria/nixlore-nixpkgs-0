From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-25.11] python3Packages.pyopenssl: backport 26.0 security fixes
Date: Tue, 05 May 2026 15:12:03 +0000
Message-ID: <510573.c4380582729@nixpkgs.nixlore.dev>
In-Reply-To: <510573@nixpkgs.nixlore.dev>
References: <510573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510573#issuecomment-4380582729
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `ceph` uses version 23.1.1 where these patches don't apply

According to OpenCVE [CVE-2026-27459](https://app.opencve.io/cve/CVE-2026-27459) applies to `>= 22.0.0, < 26.0.0` and [CVE-2026-27448](https://app.opencve.io/cve/CVE-2026-27448) to `>= 0.14.0, < 26.0.0` so this might actually be an issue.

26.05 will ship Ceph Tentacle which is back to using the regular nixpkgs versions for all things Python with no vendoring, so this is an issue specifically for 25.11 and the time it remains supported, but nonetheless an issue.
I'll have a go at backporting them, will report back later today.
