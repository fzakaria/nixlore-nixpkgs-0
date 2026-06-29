From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchPnpmDeps: pnpm 11 build spams logs on darwin and gets SIGKILL on GHA runners
Date: Mon, 29 Jun 2026 07:51:02 +0000
Message-ID: <525627.c4830164526@nixpkgs.nixlore.dev>
In-Reply-To: <525627@nixpkgs.nixlore.dev>
References: <525627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525627#issuecomment-4830164526
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The switch to `nodejs 24.16.0` didn't help on my side. I still get the error running a simple `pnpm install`.

I tried https://github.com/NixOS/nixpkgs/commit/0474123eca1dabe3d477a903d0c8de0cee768d8f and https://github.com/NixOS/nixpkgs/commit/10dd8aa1ecce33da6b584bc7be0914bccf57146b which seem to include the aforementioned PR since node is on version `24.16.0`:

```
$ type pnpm
pnpm is /nix/store/smxi4h44j1hj557lr4wjvdi5rdlarxw3-pnpm-11.9.0/bin/pnpm
$ type node
node is /nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/node
$ type npm
npm is /nix/store/1zm1xb652wk1kscxbcvbryq8y45b0gy5-nodejs-24.16.0/bin/npm
```

I have this overlay:

```nix
{
  nodejs = final.nodejs_24;
  pnpm = final.pnpm_11;
}
```

The [patch above](https://github.com/NixOS/nixpkgs/issues/525627#issuecomment-4635647418) made the warning go away. But I also don't know what that entails. I also tried the patch on pnpm `11.9.0` with success.
