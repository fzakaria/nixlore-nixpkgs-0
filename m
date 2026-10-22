From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] dprint: 0.60.1 -> 0.61.1
Date: Thu, 22 Oct 2026 16:03:33 +0000
Message-ID: <577432.c6345308110@nixpkgs.nixlore.dev>
In-Reply-To: <577432@nixpkgs.nixlore.dev>
References: <577432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577432#issuecomment-6345308110
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the GitHub API is flaky now.

```
Updating reservoir to: 14000
GET https://github.com/NixOS/nixpkgs/branch_commits/49eaff1c0969d465ba8d1207c103ccbede3bcdab - 500 with id 1018:170F06:565DA8:7C0B3F:6ADA30ED in 801ms
Commit 755b8bd4ebfca4e7b74c6158d0313c3fe8174c3c
  Author: R. Ryantm ryantm-bot@ryantm.com
  Date: Sat Oct 10 2026 16:39:08 GMT+0000 (Coordinated Universal Time)
  Error: 49eaff1c0969d465ba8d1207c103ccbede3bcdab given in 755b8bd4ebfca4e7b74c6158d0313c3fe8174c3c not found in any pickable branch.
```

On my end.

```console
> curl --silent --output /dev/null --write-out "%{http_code}\n" --header "Accept: application/json" https://github.com/NixOS/nixpkgs/branch_commits/49eaff1c0969d465ba8d1207c103ccbede3bcdab
200

> curl --silent --output /dev/null --write-out "%{http_code}\n" --header "Accept: application/json" https://github.com/NixOS/nixpkgs/branch_commits/49eaff1c0969d465ba8d1207c103ccbede3bcdab
500
```

It may be related to https://www.githubstatus.com/incidents/wq8305lppdc2
