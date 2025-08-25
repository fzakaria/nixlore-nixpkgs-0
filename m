From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.system76-io: install thelio-io ko file
Date: Mon, 25 Aug 2025 22:01:04 +0000
Message-ID: <436521.c3221872355@nixpkgs.nixlore.dev>
In-Reply-To: <436521@nixpkgs.nixlore.dev>
References: <436521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436521#issuecomment-3221872355
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I was testing this PR, I used this PR. I believe the kernel modules have to be for the same kernel build, so this is required (correct me if I misunderstood something here).

```
inputs.nixpkgs-436521.url = "github:NixOS/nixpkgs?ref=pull/436521/head";

...

pkgs-436521 = inputs.nixpkgs-436521.legacyPackages.${system};

...

boot.kernelPackages = pkgs-436521.linuxPackages_6_12;
```
