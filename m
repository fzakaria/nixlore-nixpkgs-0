From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lessc: prune deps before installing
Date: Tue, 10 Nov 2026 01:03:00 +0000
Message-ID: <576676.c6755861320@nixpkgs.nixlore.dev>
In-Reply-To: <576676@nixpkgs.nixlore.dev>
References: <576676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576676#issuecomment-6755861320
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MiggL, as Sandro found out, lessc used to incorrectly include the plugin via devDependencies. To include the plugin via nix you can use `lessc.withPlugins (p: [ p.clean-css ])` or to invoke it via shell:
```sh
$ nix-shell -E 'with import <nixpkgs> {}; lessc.withPlugins (p: [ p.clean-css ])' \
    --run 'echo "a {color: blue; }" | lessc --clean-css -'
a{color:#00f}                                                                                         
```
