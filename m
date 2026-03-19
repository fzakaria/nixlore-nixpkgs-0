From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet-sdk: add withWorkloads support
Date: Thu, 19 Mar 2026 05:34:41 +0000
Message-ID: <498033.c4087931505@nixpkgs.nixlore.dev>
In-Reply-To: <498033@nixpkgs.nixlore.dev>
References: <498033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498033#issuecomment-4087931505
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The generated workload nix stuff feels like it should be part of the existing generated expressions (versions/*.nix). Is there a reason we'd ever want to update them separately?

The two generators have different inputs, dependencies, and update cadences. `update.sh` curls the .NET release JSON with bash/jq. The workload generator nix-builds the SDK, parses its manifests, then fetches ~200 NuGet packages for hashes.

Merging them is possible but would mean the fast path (`update.sh` for a patch release) now also has to build an SDK and hit NuGet for hundreds of packages every time. Seemed easier to keep them decoupled.
