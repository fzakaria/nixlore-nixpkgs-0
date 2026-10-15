From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] php86: init at 8.6.0RC3
Date: Thu, 15 Oct 2026 08:15:29 +0000
Message-ID: <570303.c6187639285@nixpkgs.nixlore.dev>
In-Reply-To: <570303@nixpkgs.nixlore.dev>
References: <570303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570303#issuecomment-6187639285
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
error:
       … while calling the 'listToAttrs' builtin
         at /nix/store/7d27fmgafxmkn023136aca8853vbsxfl-source/loadMetaFromPath.nix:42:3:
           41| in
           42|   pkgs.lib.listToAttrs filtered
             |   ^
           43|
       … while calling the 'filter' builtin
         at /nix/store/7d27fmgafxmkn023136aca8853vbsxfl-source/loadMetaFromPath.nix:40:14:
           39|     (pkgs.lib.splitString "\n" (pkgs.lib.fileContents universeFile));
           40|   filtered = pkgs.lib.filter (x: x != null) versions;
             |              ^
           41| in
       (stack trace truncated; use '--show-trace' to show the full, detailed trace)
       error: attribute '"8.6"' missing
       at /nix/store/l2k546y70ydkmlv369dh2gjhfsrinn2b-source/pkgs/by-name/bl/blackfire/php-probe.nix:73:14:
           72|       }_${hashes.${system}.system}-php-${builtins.replaceStrings [ "." ] [ "" ] phpMajor}.so";
           73|       hash = hashes.${system}.hash.${phpMajor};
             |              ^
           74|     };
       Did you mean one of 8.1, 8.2, 8.3, 8.4 or 8.5?
```

Can you make this a throw instead of a failed dict lookup?
