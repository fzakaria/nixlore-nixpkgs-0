From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle: 8.14.7 -> 8.14.8, 9.9.1 -> 9.9.2
Date: Fri, 20 Nov 2026 19:34:24 +0000
Message-ID: <590843.c7048799498@nixpkgs.nixlore.dev>
In-Reply-To: <590843@nixpkgs.nixlore.dev>
References: <590843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590843#issuecomment-7048799498
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run the dependencies update script for all packages that changes in #588504. It resulted in no changes, so it looks like the deps.json stay unchanged this time.

FTR here is the fish shell code that I ran based on the changes from #588504:

```fish
for pkg in "cogfly" "grimmory" "jabref" "keyguard" "modrinth-app-unwrapped" "pkl-lsp" "pkl" "rush-lyrics" "schildi-revenge" "signal-cli" "velocity"
      eval (nom-build -A $pkg.mitmCache.updateScript)
      git ci -am "$pkg: update deps.json after Gradle update"
  end
```
