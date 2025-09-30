From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mdadm: 4.3 -> 4.4
Date: Tue, 30 Sep 2025 19:09:51 +0000
Message-ID: <438382.c3353462198@nixpkgs.nixlore.dev>
In-Reply-To: <438382@nixpkgs.nixlore.dev>
References: <438382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438382#issuecomment-3353462198
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected down to https://github.com/md-raid-utilities/mdadm/commit/e97c4e18c847803016aa60066cb6e57c528d83a6 `mdadm: ask user if bitmap is not set`. And indeed the test hangs on interactive input:

```
vm-test-run-systemd-initrd-swraid> machine # To optimalize recovery speed, it is recommended to enable write-indent bitmap, do you want to enable it now? [y/N]?
```
