From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib/formats: use yj instead of remarshal for toml.generate
Date: Tue, 21 Apr 2026 21:04:36 +0000
Message-ID: <510585.c4291765202@nixpkgs.nixlore.dev>
In-Reply-To: <510585@nixpkgs.nixlore.dev>
References: <510585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510585#issuecomment-4291765202
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this broke toml generations of my jujutsu config. 

It happen specifically when the attribute contains a comma.

```
nix-repl> builtins.readFile ((pkgs.formats.toml {}).generate "jj" { "stack(x,n)" = "foobar"; }) 
"\"stack(x\" = \"foobar\"\n"
```
