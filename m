From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go_1_25: v1.25.3 on 25.05 but v1.25.2 on master
Date: Tue, 04 Nov 2025 09:19:07 +0000
Message-ID: <456759.c3484819726@nixpkgs.nixlore.dev>
In-Reply-To: <456759@nixpkgs.nixlore.dev>
References: <456759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456759#issuecomment-3484819726
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But is go_latest a mass rebuild on master? I get that an update to go_1_25 triggers a mass rebuild, but shouldn't go_lastest be able to be updated? AFAIU go_latest use is restricted in nixpkgs

The mechanism of go_latest is currently only used for minor version updates, see

> Consumer outside of nixpkgs on the other hand MAY rely on this toolchain/builder if they prefer being upgraded earlier to the newest toolchain **minor** version. [[1]](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/go/README.md)

I thought about also using it for patch releases, but it is an additional maintenance burden, and there is a simple solution for downstream consumers.
