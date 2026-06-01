From: "birkb" <birkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Samba4 missing python cryptography
Date: Mon, 01 Jun 2026 21:57:44 +0000
Message-ID: <526619.c4596840162@nixpkgs.nixlore.dev>
In-Reply-To: <526619@nixpkgs.nixlore.dev>
References: <526619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526619#issuecomment-4596840162
X-GitHub-Login: birkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meanwhile i have seen https://github.com/NixOS/nixpkgs/pull/522031 and only `version = finalAttrs.version;` is missing in the versionSambaTool passthru test. @zi3m5f do you want to add that to your pull request?

```
sambatoolVersion = testers.testVersion {
      command = "${finalAttrs.finalPackage}/bin/samba-tool --version";
      package = finalAttrs.finalPackage;
      version = finalAttrs.version;
    };
```

https://github.com/NixOS/nixpkgs/pull/522031/changes#diff-f1760726334283dfe7e6fed92e979f5d08493ab074aefae2b524a56dc5e79322R348
