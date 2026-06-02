From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gguf: fix gguf-editor-gui
Date: Tue, 02 Jun 2026 18:00:22 +0000
Message-ID: <524827.c4605563129@nixpkgs.nixlore.dev>
In-Reply-To: <524827@nixpkgs.nixlore.dev>
References: <524827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524827#issuecomment-4605563129
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the optional dep was already there my bad:

The manual is not explicit about how to enable those but

```
          (pkgs.python3Packages.gguf.overridePythonAttrs (oa: {
            dependencies = oa.dependencies ++ oa.optional-dependencies.gui;
          }))
```

worked for me
