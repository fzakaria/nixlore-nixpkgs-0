From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umami: 3.0.1 -> 3.0.2
Date: Mon, 08 Dec 2025 01:16:24 +0000
Message-ID: <467820.c3624054271@nixpkgs.nixlore.dev>
In-Reply-To: <467820@nixpkgs.nixlore.dev>
References: <467820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467820#issuecomment-3624054271
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this PR the Hydra build started failing due to "Output limit exceeded": https://hydra.nixos.org/build/315955390
I checked and it seems to be over the [current 4GB limit](https://github.com/NixOS/infra/blob/6fecd0f4442ca78ac2e4102c159f4f7672a46906/build/hydra.nix#L116). Does anyone know if I can fix this within pnpm (not sure how) or if we should discuss increasing the limit?
```
$ nix path-info /nix/store/5xcbrv1rd5ghx2vv1fl7hczpwg598dpv-umami-pnpm-deps --size -h
/nix/store/5xcbrv1rd5ghx2vv1fl7hczpwg598dpv-umami-pnpm-deps        4.1 GiB
```

pinging @Scrumplex since you maintain pnpm(.fetchDeps)

EDIT: after further investigation, this seems to be due to native modules from various platforms:
```
❯ du --apparent-size -h . -d 1 | sort -h | tail -n 10
131M    ./@next+swc-linux-arm64-musl@15.5.7
132M    ./next@15.5.7_@babel+core@7.28.3_babel-plugin-react-compiler@19.1.0-rc.2_react-dom@19.2.1_react@19.2.1__react@19.2.1
132M    ./@next+swc-linux-x64-gnu@16.0.7
132M    ./@next+swc-linux-x64-musl@16.0.7
133M    ./next@16.0.7_@babel+core@7.28.3_babel-plugin-react-compiler@19.1.0-rc.2_react-dom@19.2.1_react@19.2.1__react@19.2.1
137M    ./@next+swc-linux-x64-gnu@15.5.7
137M    ./@next+swc-linux-x64-musl@15.5.7
138M    ./@next+swc-win32-x64-msvc@16.0.7
142M    ./@next+swc-win32-x64-msvc@15.5.7
4.2G    .
```

https://github.com/NixOS/nixpkgs/blob/b7da1723356bf97098dc5fd2e86d9a4db43cddaa/pkgs/development/tools/pnpm/fetch-deps/default.nix#L104

Not sure what can be done about this
