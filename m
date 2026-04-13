From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spoutwire: init at 0.4.5, pipedflow: init at 0.3.2
Date: Mon, 13 Apr 2026 20:12:01 +0000
Message-ID: <509289.c4239319981@nixpkgs.nixlore.dev>
In-Reply-To: <509289@nixpkgs.nixlore.dev>
References: <509289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509289#issuecomment-4239319981
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Force pushed to make the following change:
Instead of using
```
old mode 100644
new mode 100755
```
in the `0005-tools-package.patch` file,
```bash
chmod +x tools/package.sh
```
is used in `postPatch`.

For some reason the package did not compile when adding it into my NixOS flake.
The reason why `chmod +x tools/package.sh` is needed, is because `patchShebangs --build tools/package.sh` does not work otherwise.
And since this script is being run through `bash` it does not have the executable bit set in the upstream git repository.
