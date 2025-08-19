From: "Luukvdm" <Luukvdm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golangci-lint: Build with go 1.25
Date: Tue, 19 Aug 2025 13:49:47 +0000
Message-ID: <433687.c3200852609@nixpkgs.nixlore.dev>
In-Reply-To: <433687@nixpkgs.nixlore.dev>
References: <433687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433687#issuecomment-3200852609
X-GitHub-Login: Luukvdm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What @jimmidyson says is correct. Golang [made a promise](https://go.dev/doc/go1compat) to not make any breaking changes in new `1.*` versions. The version in the `go.mod` [declares the minimal required Go version](https://go.dev/doc/toolchain#config) required, so `1.24` projects can be compiled by `>1.24` Go versions. So there is no real reason not to use the latest Go version to compile golangci, but not using the latest version does break linting in 1.25 based projects.
