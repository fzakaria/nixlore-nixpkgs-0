From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: use nixpkgs Chromium for browser previews
Date: Fri, 11 Dec 2026 01:07:01 +0000
Message-ID: <582335.c7606092790@nixpkgs.nixlore.dev>
In-Reply-To: <582335@nixpkgs.nixlore.dev>
References: <582335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582335#issuecomment-7606092790
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@repparw thanks for the detailed suggestions. They are applied in 10a220c9d86e, rebased on master and squashed:

- `t3code-unwrapped` reads `T3CODE_BROWSER_PATH` and `T3CODE_BROWSER_APPARMOR_PATH` at runtime and keeps the upstream lookup when they are not set.
- `package.nix` sets them through `enableBrowser` and `browser ? chromium`, so a different browser, or none, does not rebuild `unwrapped`.
- `passthru.browser` and `passthru.tests.browser` are on the wrapped package, and the VM test runs against it.

I also put this on top of #555814 locally. It applies with one trivial conflict, and `t3code-desktop` only needs to forward `enableBrowser` and `browser` to `t3code-cli`. Then both of its wrappers get the variables.

@merrkry @repparw @RossSmyth about `chromium-headless-shell`, I would like your opinion before this goes further. T3 also uses this browser as the server-side in-app browser. It streams the page to web and remote clients and sends their input back, so it processes arbitrary pages interactively. For this reason, I prefer to keep the source-built `chromium` as the default: it follows Chromium security releases, as the browser policy above requires. Playwright's headless shell is a prebuilt binary that only changes with Playwright updates.

With the `browser` argument, `t3code-cli` can still use the headless shell without a rebuild of `unwrapped`. But the package has no `bin/` and no `meta.mainProgram` now, so `lib.getExe` fails on it. That change belongs to the playwright package, in a separate PR.

Do you agree with `chromium` as the default, or do you prefer the headless shell, for example for `t3code-cli` only? @RossSmyth, does this approach address your concern about the browser security rules?
