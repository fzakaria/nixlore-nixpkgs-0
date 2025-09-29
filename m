From: "wav" <wav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet-sdk-setup-hook: fix case where ln fails because file exists
Date: Mon, 29 Sep 2025 03:52:03 +0000
Message-ID: <446541.c3344758729@nixpkgs.nixlore.dev>
In-Reply-To: <446541@nixpkgs.nixlore.dev>
References: <446541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446541#issuecomment-3344758729
X-GitHub-Login: wav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the documentation, to achieve what `nix-build -A package.fetch-deps` does, I should do the following manually:
```
dotnet restore --packages out
nuget-to-json out > deps.json
```

This is what I have done and I reference it like `buildDotnetModule { nugetDeps = ./deps.json; }`

Am I doing something wrong?
