From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Sat, 07 Feb 2026 21:27:51 +0000
Message-ID: <479368.c3865511701@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-3865511701
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm curious why a JSON file is used to store the hashes, rather than a Nix file? I've seen multiple packages store its hashes like this now. Is it just because the tooling for storing JSON is better?

Yes, it's mainly because of the tooling in my opinion. For scripting it's nice to create and read JSON with `jq`, and Nix has native import and export functions for it. There are no specific tools for generating Nix code (as far I know, correct me if there are) and we have to resort to `grep`, `sed`, or writing Nix expressions as strings to files.
Some generated .nix files are being replaced with .json, for example dotnet dependencies: https://github.com/NixOS/nixpkgs/pull/362278.
