From: "tlvince" <tlvince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepseek-harness: init at 0.1.6-alpha.1
Date: Sat, 29 Aug 2026 12:49:17 +0000
Message-ID: <554081.c5462507037@nixpkgs.nixlore.dev>
In-Reply-To: <554081@nixpkgs.nixlore.dev>
References: <554081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554081#issuecomment-5462507037
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine on `aarch64-linux` with these tweaks:

```
    # pnpmDeps hash also differs on aarch64 due to optional native deps.
    pnpmDeps = old.pnpmDeps.overrideAttrs (_: {
      outputHash = "sha256-+PsdK9u3ZKv4XtSc8tBKKP48J/95/CGTMIUf8Q8dbok=";
    });
    meta = old.meta // {
      platforms = [
        "aarch64-linux"
        "x86_64-linux"
      ];
    };
```
