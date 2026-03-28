From: "pdg137" <pdg137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freedv: RADEV1 mode fails to find numpy and closes
Date: Sat, 28 Mar 2026 23:32:06 +0000
Message-ID: <503972.c4149024412@nixpkgs.nixlore.dev>
In-Reply-To: <503972@nixpkgs.nixlore.dev>
References: <503972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503972#issuecomment-4149024412
X-GitHub-Login: pdg137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Debugging notes

On the `master` version the error is a little different:

```
model file: 
import_array returned: 0
ModuleNotFoundError: No module named 'radae_txe'
Error: importing radae_txe
```

If I get into a build shell (by breaking buildPhase and running `nix-shell --pure`), then run `build_linux.sh`, it produces a `build_linux/src/freedv` which generates the same error. I can see that error being generated at https://github.com/drowe67/radae/blob/main/src/rade_api.c#L142.
