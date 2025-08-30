From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] butterfly: 2.3.3 -> 2.3.4
Date: Sat, 30 Aug 2025 10:37:00 +0000
Message-ID: <438312.c3239179798@nixpkgs.nixlore.dev>
In-Reply-To: <438312@nixpkgs.nixlore.dev>
References: <438312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438312#issuecomment-3239179798
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry, please use in `package.nix`

```nix
    pubspecSource =
      runCommand "pubspec.lock.json"
        {
          inherit src;
          nativeBuildInputs = [ yq-go ];
        }
        ''
          yq eval --output-format=json --prettyPrint $src/app/pubspec.lock > "$out"
        '';
```
