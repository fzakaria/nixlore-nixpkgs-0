From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libmamba: 2.4.0 -> 2.6.2
Date: Tue, 02 Jun 2026 09:15:10 +0000
Message-ID: <522767.c4600898328@nixpkgs.nixlore.dev>
In-Reply-To: <522767@nixpkgs.nixlore.dev>
References: <522767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522767#issuecomment-4600898328
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the wrapper in this PR broke mamba:

```
Error unknown MAMBA_EXE: "/nix/store/rkz3mfiqcfw07p8zgybsxnnwi7kz0961-mamba-cpp-2.6.2/bin/.mamba-wrapped", filename must be mamba or micromamba
```

Edit: Indeed, removing the `postInstall` step makes mamba functional again. Adding `--inherit-argv0` to the wrapper might also work, but I haven't tested it as I don't need the fallback values.
