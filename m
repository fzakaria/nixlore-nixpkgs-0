From: "pimvh" <pimvh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: remove allowAliases from python interpreter
Date: Tue, 09 Jun 2026 13:12:53 +0000
Message-ID: <529915.c4660073981@nixpkgs.nixlore.dev>
In-Reply-To: <529915@nixpkgs.nixlore.dev>
References: <529915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529915#issuecomment-4660073981
X-GitHub-Login: pimvh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to have messed up creating an overlay for unstable by doing something akin to: 
```
  modifications = final: prev: {
    config = final: prev: {
      permittedInsecurePackages = [
        "electron-39.8.10"
      ];
    };
  };

```

This replaces the nixpkgs config, and does not merge the existing attribute set. You then get an attribute set that does not have the expected 'normal' values, thus receiving this error.

I misjudged the error that I got as a result, and the manual entry I found pointed me in the wrong direction.

Unstable builds fine. You didn't miss a memo.
