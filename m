From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] entire: init at 0.4.4
Date: Mon, 16 Feb 2026 11:05:01 +0000
Message-ID: <490977.c3907837997@nixpkgs.nixlore.dev>
In-Reply-To: <490977@nixpkgs.nixlore.dev>
References: <490977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490977#issuecomment-3907837997
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I cannot use [go 1.25.6](https://github.com/NixOS/nixpkgs/pull/480465) from default branch, I use the following steps to get the `vendorHash` value.

```shell
cd /tmp
mkdir entire-cli-test
cd $_
git clone --depth 1 --branch v0.4.4 https://github.com/entireio/cli.git
cd cli
nix-shell --packages go --run "go mod download && go mod vendor"
nix hash path vendor
```
