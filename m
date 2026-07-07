From: "knightpp" <knightpp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zipline: 4.6.3 -> 4.6.4
Date: Tue, 07 Jul 2026 11:10:59 +0000
Message-ID: <539206.c4903122580@nixpkgs.nixlore.dev>
In-Reply-To: <539206@nixpkgs.nixlore.dev>
References: <539206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539206#issuecomment-4903122580
X-GitHub-Login: knightpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```diff
> diff --git a/pkgs/by-name/zi/zipline/package.nix b/pkgs/by-name/zi/zipline/package.nix
> index 1d8b39af13f9..05951189cfe2 100644
> --- a/pkgs/by-name/zi/zipline/package.nix
> +++ b/pkgs/by-name/zi/zipline/package.nix
> @@ -84,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
>      # Force build of sharp against native libvips (requires running install scripts).
>      # This is necessary for supporting old CPUs (ie. without SSE 4.2 instruction set).
>      pnpm config set nodedir ${nodejs_24}
> -    pnpm install --force --offline --frozen-lockfile
> +    npm explore sharp -- pnpm run build
>  
>      pnpm build
>  
> ```

Tests `nix-build --attr pkgs.zipline.passthru.tests` failed with this patch too :(

```
machine # [  295.495525] zipline[1192]: [2026-07-07T10:35:27 INFO   api.setup] first setup running
machine # [  297.527904] zipline[1192]: /nix/store/1ayad90mlf2liqml1866phgv9v4gphql-zipline-4.6.4/share/zipline/node_modules/.pnpm/@prisma+client@6.13.0_prisma@6.13.0_typescript@6.0.3__typescript@6.0.3/node_modules/@prisma/client/src/runtime/RequestHandler.ts:228
machine # [  297.531893] zipline[1192]:       throw new PrismaClientKnownRequestError(message, {
machine # [  297.533828] zipline[1192]:             ^
machine # [  297.536648] zipline[1192]: PrismaClientKnownRequestError:
machine # [  297.538730] zipline[1192]: Invalid `prisma.file.deleteMany()` invocation:
machine # [  297.540801] zipline[1192]: Transaction API error: Unable to start a transaction in the given time.
machine # [  297.542718] zipline[1192]:     at ui.handleRequestError (/nix/store/1ayad90mlf2liqml1866phgv9v4gphql-zipline-4.6.4/share/zipline/node_modules/.pnpm/@prisma+client@6.13.0_prisma@6.13.0_typescript@6.0.3__typescript@6.0.3/node_modules/@prisma/client/src/runtime/RequestHandler.ts:228:13)
machine # [  297.545790] zipline[1192]:     at ui.handleAndLogRequestError (/nix/store/1ayad90mlf2liqml1866phgv9v4gphql-zipline-4.6.4/share/zipline/node_modules/.pnpm/@prisma+client@6.13.0_prisma@6.13.0_typescript@6.0.3__typescript@6.0.3/node_modules/@prisma/client/src/runtime/RequestHandler.ts:174:12)
machine # [  297.547812] zipline[1192]:     at ui.request (/nix/store/1ayad90mlf2liqml1866phgv9v4gphql-zipline-4.6.4/share/zipline/node_modules/.pnpm/@prisma+client@6.13.0_prisma@6.13.0_typescript@6.0.3__typescript@6.0.3/node_modules/@prisma/client/src/runtime/RequestHandler.ts:143:12)
machine # [  297.550980] zipline[1192]:     at process.processTicksAndRejections (node:internal/process/task_queues:104:5)
machine # [  297.554276] zipline[1192]:     at async l (/nix/store/1ayad90mlf2liqml1866phgv9v4gphql-zipline-4.6.4/share/zipline/node_modules/.pnpm/@prisma+client@6.13.0_prisma@6.13.0_typescript@6.0.3__typescript@6.0.3/node_modules/@prisma/client/src/runtime/getPrismaClient.ts:862:24) {
machine # [  297.555670] zipline[1192]:   code: 'P2028',
machine # [  297.557859] zipline[1192]:   meta: { modelName: 'File' },
machine # [  297.559947] zipline[1192]:   clientVersion: '6.13.0'
machine # [  297.563296] zipline[1192]: }
```
