From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet-sdk-setup-hook: fix case where ln fails because file exists
Date: Tue, 30 Sep 2025 13:17:36 +0000
Message-ID: <446541.c3352108307@nixpkgs.nixlore.dev>
In-Reply-To: <446541@nixpkgs.nixlore.dev>
References: <446541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446541#issuecomment-3352108307
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A message along those lines would probably be a good idea.

> So nuget-to-json ./packages > deps.json is infact different to nix-build -A fetch-deps; ./result

The difference is that in `fetch-deps`, the `configureNuget` phase is run, which patches nuget.config to find the sdk packages from nixpkgs.  That stops them from being written to deps.json.

In theory you could patch the config yourself in the same way (e.g. in a dev-shell), or you could even remove the packages at build time with something like `dotnet-sdk = dotnet-sdk // { packages = []; targetPackages = []; }`.  Neither of those is very intuitive though, so I'd always recommend `fetch-deps` if it's an option.  I do think the docs should be updated, but I'm not sure what they should say exactly.
