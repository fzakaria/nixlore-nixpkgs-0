From: "mm1995tk" <mm1995tk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dalfox: build with rustPlatform
Date: Tue, 30 Jun 2026 14:21:59 +0000
Message-ID: <537065.c4844500757@nixpkgs.nixlore.dev>
In-Reply-To: <537065@nixpkgs.nixlore.dev>
References: <537065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537065#issuecomment-4844500757
X-GitHub-Login: mm1995tk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks — fixed. Many of dalfox's unit tests (`oob::interactsh::*`, `scanning::light_verify::*`, `utils::http::*`, …) perform live HTTP / OOB requests and fail in the sandbox, which is why the previous Go package set `doCheck = false # Tests require network access`. I dropped that by mistake; I've restored `doCheck = false` (with a comment). Build + `result/bin/dalfox --version` still pass.
