From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfram-engine: update to 15.0.0
Date: Tue, 08 Dec 2026 03:45:35 +0000
Message-ID: <579097.c7505102592@nixpkgs.nixlore.dev>
In-Reply-To: <579097@nixpkgs.nixlore.dev>
References: <579097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579097#issuecomment-7505102592
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
wolfram-engine.overrideAttrs (finalAttrs: prevAttrs: {
  src = fetchurl {
    name = prevAttrs.src.name;
    url = "https://account.wolfram.com/dl/WolframEngine?version=${finalAttrs.version}&platform=Linux&downloadManager=false&includesDocumentation=false";
    sha256 = prevAttrs.src.outputHash;
  };
})
```

This is actually working great with current nixpkgs.
