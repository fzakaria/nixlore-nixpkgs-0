From: "mihem" <mihem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quarto: exception when building with syntax highlighting
Date: Sun, 28 Jun 2026 08:45:23 +0000
Message-ID: <519484.c4825420112@nixpkgs.nixlore.dev>
In-Reply-To: <519484@nixpkgs.nixlore.dev>
References: <519484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519484#issuecomment-4825420112
X-GitHub-Login: mihem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch fixed the syntax-highligh error, but I encounted another error
```
jog.lua: Don't know how to traverse TableBody
```

This patch worked for me

```nix
   quarto_patched = pkgs.quarto.overrideAttrs (old: {
     postFixup = (old.postFixup or "") + ''
       substituteInPlace $out/bin/quarto.js \
         --replace-fail 'kSyntaxHighlighting = "syntax-highlighting"' 'kSyntaxHighlighting = "highlight-style"' \
         --replace-fail '"--syntax-highlighting"' '"--highlight-style"'
       substituteInPlace $out/share/filters/modules/jog.lua \
         --replace-fail "elseif tp == 'pandoc TableHead' or tp == 'pandoc TableFoot' or" "elseif tp == 'pandoc TableBody' or tp == 'TableBody' then
    element.head = jogger(element.head)
    element.body = jogger(element.body)
  elseif tp == 'pandoc TableHead' or tp == 'pandoc TableFoot' or"
     '';
   });

```

Thanks to LLM, So not sure this is the most elegan version but at least worked.
