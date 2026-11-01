From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [26.05] electron_45: init at 45.2.3
Date: Sun, 01 Nov 2026 11:58:53 +0000
Message-ID: <581617.c6557622737@nixpkgs.nixlore.dev>
In-Reply-To: <581617@nixpkgs.nixlore.dev>
References: <581617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581617#issuecomment-6557622737
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not build yet.
```
Executing yarnBerryConfigHook
Validating consistency between /build/src/electron/yarn.lock and /nix/store/kmmzzln0bmjpi3rj2bvzidadb1kw3095-offline/yarn.lock
Validating consistency of missing-hashes.json
➤ YN0000: Successfully set enableTelemetry to false
➤ YN0000: Successfully set enableGlobalCache to false
➤ YN0000: · Yarn 4.14.1
➤ YN0000: ┌ Resolution step
➤ YN0085: │ + typescript@patch:typescript@npm%3A7.0.2#optional!builtin<compat/typescript>::version=7.0.2&hash=5786d5
➤ YN0085: │ - typescript@patch:typescript@npm%3A7.0.2#optional!builtin<compat/typescript>::version=7.0.2&hash=3bafbf
➤ YN0000: └ Completed
➤ YN0000: ┌ Fetch step
➤ YN0001: │ Error: typescript@patch:typescript@npm%3A7.0.2#optional!builtin<compat/typescript>::version=7.0.2&hash=5786d5: ENOENT: no such file or directory, lstat '/node_modules/typescript/lib/_tsc.js'
    at Bc (/nix/store/jr0mbhgvqwj8rdgy3kisz9g7c61z4vcl-yarn-berry-offline-4.14.1/bin/yarn:4:1321)
    at Object.vje (/nix/store/jr0mbhgvqwj8rdgy3kisz9g7c61z4vcl-yarn-berry-offline-4.14.1/bin/yarn:4:1589)
    at ps.lstatSync (/nix/store/jr0mbhgvqwj8rdgy3kisz9g7c61z4vcl-yarn-berry-offline-4.14.1/bin/yarn:148:205052)
    at ps.lstatPromise (/nix/store/jr0mbhgvqwj8rdgy3kisz9g7c61z4vcl-yarn-berry-offline-4.14.1/bin/yarn:148:204825)
    at bn.lstatPromise (/nix/store/jr0mbhgvqwj8rdgy3kisz9g7c61z4vcl-yarn-berry-offline-4.14.1/bin/yarn:9:2311)
    at k1 (/nix/store/jr0mbhgvqwj8rdgy3kisz9g7c61z4vcl-yarn-berry-offline-4.14.1/bin/yarn:718:9044)
    at mL (/nix/store/jr0mbhgvqwj8rdgy3kisz9g7c61z4vcl-yarn-berry-offline-4.14.1/bin/yarn:720:224)
    at rP.patchPackage (/nix/store/jr0mbhgvqwj8rdgy3kisz9g7c61z4vcl-yarn-berry-offline-4.14.1/bin/yarn:724:2073)
    at async S (/nix/store/jr0mbhgvqwj8rdgy3kisz9g7c61z4vcl-yarn-berry-offline-4.14.1/bin/yarn:197:1641)
    at async x (/nix/store/jr0mbhgvqwj8rdgy3kisz9g7c61z4vcl-yarn-berry-offline-4.14.1/bin/yarn:197:1981)
➤ YN0000: └ Completed in 0s 479ms
➤ YN0000: · Failed with errors in 0s 599ms
```
Probably this: https://github.com/NixOS/nixpkgs/pull/554800#issuecomment-5384479868
> The build error seems to be caused by a compatibility issue between TypeScript 7 and yarn < v4.17.1, see yarnpkg/berry#7190.
