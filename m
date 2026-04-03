From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tdarr-node: Missing CCExtractor
Date: Fri, 03 Apr 2026 00:54:09 +0000
Message-ID: <505669.c4181219114@nixpkgs.nixlore.dev>
In-Reply-To: <505669@nixpkgs.nixlore.dev>
References: <505669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505669#issuecomment-4181219114
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, sorry to bother again. I added this to the node config:
```nix
services.tdarr.nodes.<name>.pathTranslators = [
      {
        server = "/mnt/cache/tdarr/cache";
        node = "/tmp";
      }
    ];
```
and it wasn't added to the tdarr node config, so maybe you could check this too.
Also I observed a strange beheviour, I saw this in the node logs: `http://0.0.0.0:8266/api/v2/update-node`. Sure this can't work and my serverURL is correct. I had to modify `serverIP` in the node config itself. Sure this is a bug and not related to your effort here. The fields (also the port) are deprecated, but without this the node always tried 0.0.0.0 and aren't able to work. So maybe add the possibility to configure this via nix.
