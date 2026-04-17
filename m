From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headlamp, headlamp-server, headlamp-frontend: init at 0.41.0
Date: Fri, 17 Apr 2026 00:33:06 +0000
Message-ID: <504779.rc3097225742@nixpkgs.nixlore.dev>
In-Reply-To: <504779.patch.3711f251d961@nixpkgs.nixlore.dev>
References: <504779@nixpkgs.nixlore.dev> <504779.patch.3711f251d961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504779#discussion_r3097225742
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headlamp/package.nix b/pkgs/by-name/he/headlamp/package.nix
> @@ -0,0 +1,223 @@
> [...]
> +    Object.defineProperty(process, 'resourcesPath', {
> +      get: () => resourcesPath,
> +      configurable: false,
> +    });
> +    app.setVersion('${version}');
> +    app.setName('Headlamp');
> +    require('./build/main.js');
> +    ENTRY

The `cat <<ENTRY` heredoc that generates `main.js` has an indented terminator (`ENTRY`). For `<<ENTRY`, the terminator must be at column 0 (or use `<<-ENTRY` with tab-indented terminator). With the current indentation, the heredoc likely won’t close, causing the install phase to fail/hang. Fix by unindenting the heredoc body/terminator and/or using a quoted delimiter (e.g. `<<'ENTRY'`) to prevent accidental shell expansions.
```suggestion
    cat > $out/lib/headlamp/app/main.js <<'ENTRY'
const path = require('path');
const { app } = require('electron');
const resourcesPath = path.resolve(__dirname, '..', 'resources');
Object.defineProperty(process, 'resourcesPath', {
  get: () => resourcesPath,
  configurable: false,
});
app.setVersion('@version@');
app.setName('Headlamp');
require('./build/main.js');
ENTRY
    substituteInPlace $out/lib/headlamp/app/main.js \
      --replace-fail '@version@' '${version}'
```
