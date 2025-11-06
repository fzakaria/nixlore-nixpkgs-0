From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {lima,colima}: use pkill from nixpkgs on non-darwin
Date: Thu, 06 Nov 2025 04:34:32 +0000
Message-ID: <458941.rc2497293596@nixpkgs.nixlore.dev>
In-Reply-To: <458941.patch.a9b8ff8c8cae@nixpkgs.nixlore.dev>
References: <458941@nixpkgs.nixlore.dev> <458941.patch.a9b8ff8c8cae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458941#discussion_r2497293596
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lima/package.nix b/pkgs/by-name/li/lima/package.nix
> @@ -40,6 +41,13 @@ buildGoModule (finalAttrs: {
> [...]
>        --replace-fail 'rm -rf _output vendor' 'rm -rf _output'
> +  ''
> +  + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
> +    substituteInPlace pkg/networks/commands.go \
> +      --replace-fail '/usr/bin/pkill' '${lib.getExe' procps "pkill"}'
> +
> +    substituteInPlace pkg/networks/usernet/recoincile.go \
> +      --replace-fail '/usr/bin/pkill' '${lib.getExe' procps "pkill"}'

**praise**:

I can reproduce this by

```console
> limactl start --network=lima:user-v2
> limactl stop
...
INFO[0000] [hostagent] Shutting down QEMU with the power button
INFO[0000] [hostagent] Sending QMP system_powerdown command
INFO[0001] [hostagent] QEMU has exited
INFO[0001] Waiting for the instance to shut down
INFO[0002] The instance default has shut down
FATA[0002] failed to stop usernet "user-v2": failed to run [/usr/bin/pkill -F /home/uname/.lima/_networks/user-v2/usernet_user-v2.pid]: stdout="", stderr="": fork/exec /usr/bin/pkill: no such file or directory
```
