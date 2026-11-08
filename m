From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_{26,27}: stop misusing build script environment variables
Date: Sun, 08 Nov 2026 02:31:12 +0000
Message-ID: <565635.c6716203755@nixpkgs.nixlore.dev>
In-Reply-To: <565635@nixpkgs.nixlore.dev>
References: <565635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635#issuecomment-6716203755
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to push a change to the `aws-lc` PR that bring gcc into the build environment for the symbol reader.
https://github.com/NixOS/nixpkgs/compare/46c7b5599025bd994623962825279697dbdd29f4..ee9d82be436cb575081dc2459ff358a077a59e70

What this seems to indicate to me is that we may break usage of the Go compiler outside of `buildGoModule` if it is done in an an environment without CC.
