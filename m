From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Fri, 06 Feb 2026 17:29:13 +0000
Message-ID: <479368.c3861718009@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-3861718009
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my last force pushes I squashed the commits and added version overriding.

For example to use a newer version on linux, first check the version at https://launcher.hytale.com/version/release/launcher.json. Then override the package with that version and an empty hash for your system:
```nix
hytale-launcher.override {
  version = "2026.02.03-6e80ea9";
  hytaleHashes.x86_64-linux = "";
}
```
Build the package or your config that uses the package, and paste the hash from the build's error message to the empty hash above.
