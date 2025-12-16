From: "aionescu" <aionescu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-utils: add unpackVsixSetupHook
Date: Tue, 16 Dec 2025 00:06:21 +0000
Message-ID: <464215.c3658111131@nixpkgs.nixlore.dev>
In-Reply-To: <464215@nixpkgs.nixlore.dev>
References: <464215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464215#issuecomment-3658111131
X-GitHub-Login: aionescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xiaoxiangmoe @SuperSandro2000 I think this change broke the build process of [`nix-vscode-extensions`](https://github.com/nix-community/nix-vscode-extensions).

After updating my `nixpkgs` to a rev that includes this change, VSCode extensions from the linked repo are failing to build with the following error, which seems related to this change:

```bash
> nix log /nix/store/2anwn6c0m61ckidyqaidb1m6qqs46fz3-vscode-extension-a5huynh-vscode-ron-0.10.0.drv
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/kr81mvcrgcmkpvgjbkzj11v9rn60bsdp-vscode-ron-0.10.0.zip
do not know how to unpack source archive /nix/store/kr81mvcrgcmkpvgjbkzj11v9rn60bsdp-vscode-ron-0.10.0.zip
```

There's also a [related issue](https://github.com/nix-community/nix-vscode-extensions/issues/160) in the linked repo.
