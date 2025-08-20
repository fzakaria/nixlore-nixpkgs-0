From: "ilovethensa" <ilovethensa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature Request: Support Community Nodes in the n8n Module
Date: Wed, 20 Aug 2025 07:26:39 +0000
Message-ID: <435198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435198
X-GitHub-Login: ilovethensa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be great if the NixOS `n8n` module supported installing [n8n community nodes](https://docs.n8n.io/integrations/community-nodes/installation/) declaratively.

On non-NixOS systems, community nodes can be installed via:

```bash
npm i n8n-nodes-nodeName
```

But on NixOS this isn’t feasible, since packages need to come from the Nix store rather than being installed at runtime. This makes it difficult to use community nodes with the current `services.n8n` module.

It would be ideal if the module provided an option like:

```nix
services.n8n = {
  enable = true;
  extensions = with pkgs; [
    n8nPackages.n8n-imap
  ];
};
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/435198
