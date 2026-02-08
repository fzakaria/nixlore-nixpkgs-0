From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarnConfigHook: prevent yarn from resolving dependencies using git
Date: Sun, 08 Feb 2026 10:20:49 +0000
Message-ID: <488109.c3866918467@nixpkgs.nixlore.dev>
In-Reply-To: <488109@nixpkgs.nixlore.dev>
References: <488109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488109#issuecomment-3866918467
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is nixpkgs-review running?

No, 251 builds is a bit too many for me. I did run however:

```sh
nix build -Lf. $(git-grep -l yarnConfigHook pkgs/by-name/ | shuf | head -15 | cut -d/ -f4)
```

Which built these:

```
/nix/store/z18i04kpjarh7zms6690f2hajrfazdl1-coc-solargraph-1.2.4
/nix/store/2lcv2p5hp1sqp3fa4xbpn14d8xgy6nf5-gatsby-cli-5.16.0
/nix/store/4pwz3i7zp0mjj3b1mhrbz5j9k43kv5s6-webassemblyjs-repl-1.14.1
/nix/store/pzzdrgvarhm0k5rd3wyxqxkywzbbvq91-kanri-0.8.2
/nix/store/dfpxriyj26x3a56xjpiw69xhk4rwb6dn-coc-toml-1.2.5
/nix/store/k36zk2p7gspvfa6a7352jaadz618jmal-cloudflare-cli-5.1.2
/nix/store/mys8rb0bwh982j1pz3pcw3n7y9w7599p-akkoma-fe-3.12.0
/nix/store/2pmvaaggpi7ikx9xmhy3x2j0rpklaqrv-yarn-berry-4.12.0
/nix/store/q35yw8wqk5z5i301myndcdnznygp38g9-gitmoji-cli-9.7.0
/nix/store/yq75z5mzndh7bwym6kp1zz87379zc7gm-freetube-0.23.13
/nix/store/lid4459pxnpx26qjf8yz87kxf6g9izpv-ente-desktop-1.7.15
/nix/store/9da4ing9f6i5vx1wxg551hcxf91wfpax-v2raya-2.2.7.5
/nix/store/sb8y9k8zs06lgfg6ly3cv1bidj39p4v8-vim-language-server-2.3.1
/nix/store/yfqzb7bxk9gr3aw0b173rl5d1xbhhzfd-gancio-1.28.2
/nix/store/ijar4ywjgg6a5w5xbj5wnw85hp8xvj6q-lasuite-docs-collaboration-server-4.4.0
```

And found no regressions.
