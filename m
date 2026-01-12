From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: add socat and bubblewrap to enable sandboxing
Date: Mon, 12 Jan 2026 14:57:15 +0000
Message-ID: <478676.c3738972337@nixpkgs.nixlore.dev>
In-Reply-To: <478676@nixpkgs.nixlore.dev>
References: <478676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478676#issuecomment-3738972337
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't add bubblewrap and socat into macos. This should only added in linux.

```js
  if (((R3 = A), !SVB())) {
    let G = RR(),
      Z = "Sandbox dependencies are not available on this system.";
    if (G === "linux")
      Z += " Required: ripgrep (rg), bubblewrap (bwrap), and socat.";
    else if (G === "macos") Z += " Required: ripgrep (rg).";
    else Z += ` Platform '${G}' is not supported.`;
    throw Error(Z);
  }
```

Also change commit message to `claude-code: add socat and bubblewrap to enable sandboxing in linux`
